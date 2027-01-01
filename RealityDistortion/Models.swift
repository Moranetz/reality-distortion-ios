import Foundation

struct Tag: Equatable, Hashable {
    let raw: String
    var displayName: String {
        // "BINARY CHOICES" → "BINARY CHOICES" (already display-ready, all caps)
        return raw
    }
}

extension Tag {
    static let reframe = Tag(raw: "REFRAME")
    static let scarcity = Tag(raw: "SCARCITY")
    static let binary = Tag(raw: "BINARY")
    static let binaryChoices = Tag(raw: "BINARY CHOICES")
    static let inevitability = Tag(raw: "INEVITABILITY")
    static let logic = Tag(raw: "LOGIC")
    static let synergy = Tag(raw: "SYNERGY")
}

struct FragmentOption: Identifiable, Hashable {
    let id = UUID()
    let text: String
    let certainty: Int
    let aggression: Int
    let framing: Int
    let tags: [Tag]
}

struct Fragment: Identifiable {
    let id = UUID()
    let label: String
    let options: [FragmentOption]
}

struct Scenario: Identifiable {
    let id = UUID()
    let npc: String
    let weakness: String
    let dialogue: String
    let resistanceWeakness: [Tag]
    let fragments: [Fragment]
}

struct TechniqueInfo {
    let name: String
    let principle: String
}

enum TechniqueLibrary {
    static let entries: [(name: String, principle: String)] = [
        ("Reframe", "Describe the same facts another way, so they lead somewhere else. (Kahneman)"),
        ("Scarcity", "People often react more strongly to losing something than to gaining it. How much varies by study. (Cialdini, Kahneman)"),
        ("Binary", "Offer two choices and hide the rest."),
        ("Inevitability", "Talk as if it has already been decided, so saying no feels pointless."),
        ("Logic", "Give a reason. In one study even an empty reason worked for a small favor, but not for a bigger one. (Langer 1978)"),
        ("Synergy", "A reframe and a reason in the same reply. This game gives you extra for it."),
    ]

    /// Look up principle string for a tag's raw value (matches the tags emitted by ScenariosData).
    static func principle(for tagRaw: String) -> String? {
        switch tagRaw.uppercased() {
        case "REFRAME": return entries[0].principle
        case "SCARCITY": return entries[1].principle
        case "BINARY", "BINARY CHOICES": return entries[2].principle
        case "INEVITABILITY": return entries[3].principle
        case "LOGIC": return entries[4].principle
        case "SYNERGY": return entries[5].principle
        default: return nil
        }
    }
}

struct DeployResult {
    enum Outcome: String { case victory, partial, defeat }
    let outcome: Outcome
    let title: String
    let certainty: Int
    let aggression: Int
    let framing: Int
    let bonus: Int
    let total: Int
    let max: Int
    let allTags: [Tag]
    let reaction: String
    let analysis: [AnalysisRow]
    let combos: [String]
    var pct: Double { Double(total) / Double(max) }

    struct AnalysisRow: Identifiable {
        let id = UUID()
        let name: String
        let count: Int
        let targetsWeakness: Bool
        let principle: String
    }
}

@MainActor
final class GameState: ObservableObject {
    @Published var phase: Phase = .intro
    @Published var currentScenarioIndex: Int = 0
    @Published var dominanceScore: Int = 0
    @Published var victories: Int = 0
    @Published var selections: [Int] = []
    /// The order each part's lines are listed in. The second line used to win every conversation,
    /// so the lists are shuffled whenever a conversation starts.
    @Published var optionOrder: [[Int]] = []
    @Published var editorOpenFragmentIndex: Int? = nil
    @Published var deployed: DeployResult? = nil
    /// How each conversation went, in order.
    @Published var results: [DeployResult.Outcome] = []

    enum Phase { case intro, game, finalResults }

    var currentScenario: Scenario {
        ScenariosData.all[currentScenarioIndex]
    }

    var totalScenarios: Int { ScenariosData.all.count }

    func startGame() {
        phase = .game
        loadScenario(0)
    }

    func loadScenario(_ index: Int) {
        if index >= ScenariosData.all.count {
            phase = .finalResults
            return
        }
        currentScenarioIndex = index
        let s = ScenariosData.all[index]
        selections = Array(repeating: 0, count: s.fragments.count)
        optionOrder = s.fragments.map { Array($0.options.indices).shuffled() }
        editorOpenFragmentIndex = nil
        deployed = nil
    }

    func nextScenario() {
        loadScenario(currentScenarioIndex + 1)
    }

    func openEditor(_ fragmentIndex: Int) {
        editorOpenFragmentIndex = fragmentIndex
    }

    func selectOption(fragmentIndex: Int, optionIndex: Int) {
        guard fragmentIndex < selections.count else { return }
        selections[fragmentIndex] = optionIndex
        editorOpenFragmentIndex = nil
    }

    func closeEditor() {
        editorOpenFragmentIndex = nil
    }

    func computeScores() -> (certainty: Int, aggression: Int, framing: Int, bonus: Int, total: Int, max: Int, allTags: [Tag]) {
        let s = currentScenario
        var certainty = 0, aggression = 0, framing = 0
        var allTags: [Tag] = []
        for (i, frag) in s.fragments.enumerated() {
            let opt = frag.options[selections[i]]
            certainty += opt.certainty
            aggression += opt.aggression
            framing += opt.framing
            allTags.append(contentsOf: opt.tags)
        }
        let bonus = calcCombo(scenario: s, tags: allTags)
        let total = certainty + aggression + framing + bonus
        let max = s.fragments.count * 9 + 20
        return (certainty, aggression, framing, bonus, total, max, allTags)
    }

    func calcCombo(scenario s: Scenario, tags: [Tag]) -> Int {
        var bonus = 0
        for weakness in s.resistanceWeakness {
            let n = tags.filter { $0 == weakness }.count
            if n >= 2 { bonus += n * 3 }
            else if n == 1 { bonus += 2 }
        }
        if tags.contains(.logic) && tags.contains(.reframe) { bonus += 4 }
        if Set(tags).count >= 3 { bonus += 3 }
        return bonus
    }

    func currentCombos() -> [String] {
        let (_, _, _, _, _, _, allTags) = computeScores()
        let s = currentScenario
        var combos: [String] = []
        for weakness in s.resistanceWeakness {
            let n = allTags.filter { $0 == weakness }.count
            if n >= 2 {
                combos.append("\(weakness.displayName.capitalized) ×\(n), a weak spot: +\(n * 3)")
            } else if n == 1 {
                combos.append("\(weakness.displayName.capitalized), a weak spot: +2")
            }
        }
        if allTags.contains(.logic) && allTags.contains(.reframe) {
            combos.append("Logic with a reframe: +4")
        }
        let uniqueCount = Set(allTags).count
        if uniqueCount >= 3 {
            combos.append("\(uniqueCount) different techniques: +3")
        }
        return combos
    }

    func deploy() {
        let scores = computeScores()
        let pct = Double(scores.total) / Double(scores.max)

        let outcome: DeployResult.Outcome
        let title: String
        let reaction: String

        if pct >= 0.7 {
            outcome = .victory
            title = "DOMINATED"
            victories += 1
            dominanceScore += scores.total
            reaction = victoryReaction(for: currentScenario.npc)
        } else if pct >= 0.45 {
            outcome = .partial
            title = "PARTIAL INFLUENCE"
            dominanceScore += scores.total / 2
            reaction = partialReaction(for: currentScenario.npc)
        } else {
            outcome = .defeat
            title = "RESISTED"
            reaction = defeatReaction(for: currentScenario.npc)
        }

        results.append(outcome)

        // Analysis rows
        let unique = Array(Set(scores.allTags))
        let analysis: [DeployResult.AnalysisRow] = unique.compactMap { tag in
            guard let principle = TechniqueLibrary.principle(for: tag.raw) else { return nil }
            let count = scores.allTags.filter { $0 == tag }.count
            let targets = currentScenario.resistanceWeakness.contains(tag)
            return DeployResult.AnalysisRow(
                name: tag.displayName.capitalized,
                count: count,
                targetsWeakness: targets,
                principle: principle
            )
        }.sorted { $0.name < $1.name }

        deployed = DeployResult(
            outcome: outcome,
            title: title,
            certainty: scores.certainty,
            aggression: scores.aggression,
            framing: scores.framing,
            bonus: scores.bonus,
            total: scores.total,
            max: scores.max,
            allTags: scores.allTags,
            reaction: reaction,
            analysis: analysis,
            combos: currentCombos()
        )
    }

    func reset() {
        phase = .intro
        currentScenarioIndex = 0
        dominanceScore = 0
        victories = 0
        selections = []
        editorOpenFragmentIndex = nil
        deployed = nil
        results = []
    }

    // MARK: - NPC reaction strings (transcribed from index.html)

    private func victoryReaction(for npc: String) -> String {
        switch npc {
        case "The Skeptical Investor":
            return "…I see your point. Let's talk numbers."
        case "The Corporate Gatekeeper":
            return "You may have something here. I'll bring it to the board."
        case "The Exhausted Partner":
            return "I hear you. Let's try it your way."
        case "The Expert Critic":
            return "Hmm. You've considered this more carefully than I assumed."
        case "The Risk-Averse Client":
            return "Alright. The risk of NOT moving is what I was missing."
        case "The Territorial Manager":
            return "Fine. Bring me a one-pager and I'll champion it upstairs."
        case "The Visionary CEO":
            return "You see further than I expected. Let's push the timeline."
        case "The Burned Founder":
            return "…this is different. Walk me through the next step."
        default:
            return "The frame has shifted. They see it now."
        }
    }

    private func partialReaction(for npc: String) -> String {
        switch npc {
        case "The Skeptical Investor":
            return "I'm intrigued, but I need more before I commit."
        case "The Corporate Gatekeeper":
            return "Send me a memo. I'll think about it."
        case "The Exhausted Partner":
            return "Maybe. I need to sit with this."
        case "The Expert Critic":
            return "Reasonable, but unproven."
        case "The Risk-Averse Client":
            return "I see the case. I'm not there yet."
        case "The Territorial Manager":
            return "Interesting. Let's circle back."
        case "The Visionary CEO":
            return "You have my attention. Not yet my conviction."
        case "The Burned Founder":
            return "Hm. I'd want to see the receipts."
        default:
            return "They're listening, not convinced."
        }
    }

    private func defeatReaction(for npc: String) -> String {
        switch npc {
        case "The Skeptical Investor":
            return "Pass. Come back when you've actually built something."
        case "The Corporate Gatekeeper":
            return "Not a fit for our procedures."
        case "The Exhausted Partner":
            return "I'm too tired for this conversation."
        case "The Expert Critic":
            return "You're describing a problem I've already seen solved."
        case "The Risk-Averse Client":
            return "Too uncertain. We'll stay with what works."
        case "The Territorial Manager":
            return "Not your call."
        case "The Visionary CEO":
            return "Small thinking. Come back with a bigger vision."
        case "The Burned Founder":
            return "I've heard this exact pitch before. It didn't work then either."
        default:
            return "They resist the frame. Try again."
        }
    }
}
