import SwiftUI

struct GameView: View {
    @EnvironmentObject var game: GameState
    @Environment(\.accessibilityReduceMotion) private var still

    private var mood: DogView.Mood {
        switch game.deployed?.outcome {
        case .victory: .won
        case .partial: .thinking
        case .defeat: .refused
        case nil: .wary
        }
    }

    var body: some View {
        let s = game.currentScenario, dog = Dog.of(s.npc), scores = game.computeScores()
        // The partner is the one you have to live with.
        let doghouse = game.deployed?.outcome == .victory && s.npc == "The Exhausted Partner"
        ScrollViewReader { scroll in
            ScrollView {
                VStack(spacing: 14) {
                    HStack {
                        Text("\(game.currentScenarioIndex + 1) of \(game.totalScenarios)")
                        Spacer()
                        Text("\(game.victories) won")
                    }
                    .font(Yard.words(16, .bold))

                    VStack(spacing: 0) {
                        Text(s.npc).font(Yard.title(28)).multilineTextAlignment(.center)
                            .accessibilityAddTraits(.isHeader)
                        Text("Weak spot: \(s.weakness.lowercased())").font(Yard.words(16))
                        DogView(dog: dog, mood: mood, push: min(1, Double(scores.total) / Double(scores.max) / 0.7))
                            .frame(height: 180)
                            .padding(.top, dog.ears == .up || dog.ears == .puff ? 12 : -4)
                            .padding(.bottom, 4)
                            .animation(still ? nil : .spring(response: 0.45, dampingFraction: 0.55), value: scores.total)
                            .animation(still ? nil : .spring(response: 0.45, dampingFraction: 0.55), value: mood)
                        Bubble(text: game.deployed?.reaction ?? s.dialogue)
                    }

                    if let result = game.deployed {
                        ReactionView(result: result, doghouse: doghouse)
                    } else {
                        ReplyCard(scores: scores)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 8)
                .padding(.bottom, 16)
                .frame(maxWidth: 560)
                .frame(maxWidth: .infinity)
                .id("top")
            }
            .onChange(of: game.deployed == nil) { _ in scroll.scrollTo("top", anchor: .top) }
            .onChange(of: game.currentScenarioIndex) { _ in scroll.scrollTo("top", anchor: .top) }
        }
        .foregroundStyle(Yard.ink)
        .safeAreaInset(edge: .bottom) {
            VStack(spacing: 10) {
                if game.deployed == nil { PushBar(total: scores.total, max: scores.max) }
                Button(game.deployed == nil ? "Say it" : game.currentScenarioIndex + 1 < game.totalScenarios ? "Next dog" : "See how you did") {
                    if game.deployed == nil {
                        game.deploy()
                        UINotificationFeedbackGenerator().notificationOccurred(game.deployed?.outcome == .defeat ? .error : .success)
                    } else { game.nextScenario() }
                }
                .buttonStyle(YardButtonStyle())
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .frame(maxWidth: 560)
            .frame(maxWidth: .infinity)
            .background(dog.field)
        }
        .background(dog.field.ignoresSafeArea())
        .sheet(item: Binding(
            get: { game.editorOpenFragmentIndex.map { EditorIdx(index: $0) } },
            set: { _ in game.closeEditor() }
        )) { item in
            EditorSheetView(fragmentIndex: item.index)
                .environmentObject(game)
                .presentationDetents([.large])
        }
    }
}

private struct EditorIdx: Identifiable {
    let index: Int
    var id: Int { index }
}

/// Your reply as one sentence. Every part of it can be swapped.
struct ReplyCard: View {
    @EnvironmentObject var game: GameState
    let scores: (certainty: Int, aggression: Int, framing: Int, bonus: Int, total: Int, max: Int, allTags: [Tag])

    var body: some View {
        Card {
            Text("Your reply. Tap a part to change it.").font(Yard.words(15, .bold))
            FlowLayout(spacing: 7) {
                ForEach(Array(game.currentScenario.fragments.enumerated()), id: \.offset) { i, part in
                    let line = part.options[game.selections[i]]
                    Button { game.openEditor(i) } label: {
                        Text(line.text)
                            .font(Yard.title(18))
                            .multilineTextAlignment(.leading)
                            .padding(.horizontal, 11)
                            .padding(.vertical, 7)
                            .frame(minWidth: 44, minHeight: 44)
                            .background(RoundedRectangle(cornerRadius: 12, style: .continuous).fill(line.tags.isEmpty ? Yard.paper : Yard.gold))
                    }
                    .buttonStyle(.plain)
                    .accessibilityHint("Changes the \(part.label.lowercased())")
                }
            }
            ForEach(game.currentCombos(), id: \.self) { combo in
                Text(combo).font(Yard.words(15))
            }
        }
    }
}
