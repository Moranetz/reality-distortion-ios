import SwiftUI

struct GameView: View {
    @EnvironmentObject var game: GameState

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Progress + stats
            VStack(alignment: .leading, spacing: 12) {
                HStack(spacing: 12) {
                    Text("Scenario \(game.currentScenarioIndex + 1) / \(game.totalScenarios)")
                        .font(RDTheme.tLabel())
                        .kerning(RDTheme.labelKerning())
                        .textCase(.uppercase)
                        .foregroundStyle(RDTheme.muted)
                    Spacer()
                }
                RDProgressBar(fraction: Double(game.currentScenarioIndex) / Double(game.totalScenarios))

                HStack(spacing: 8) {
                    RDStatPill(label: "Score", value: "\(game.dominanceScore)")
                    RDStatPill(label: "Victories", value: "\(game.victories)")
                    RDStatPill(label: "Scenario", value: "\(game.currentScenarioIndex + 1)")
                }
            }

            // Game card
            RDCard {
                VStack(alignment: .leading, spacing: 20) {
                    NPCSection()
                    if game.deployed == nil {
                        FragmentSlotsView()
                        PowerMeterView()
                        Button(action: {
                            game.deploy()
                        }) {
                            Text("Deploy Response")
                        }
                        .buttonStyle(RDPrimaryButtonStyle())
                    } else if let result = game.deployed {
                        ReactionView(result: result)
                    }
                }
            }
        }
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

struct NPCSection: View {
    @EnvironmentObject var game: GameState

    var body: some View {
        let s = game.currentScenario
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .firstTextBaseline, spacing: 12) {
                Text(s.npc)
                    .font(.system(size: 17, weight: .bold))
                    .foregroundStyle(RDTheme.bright)
                Spacer()
                RDChip(text: "Weakness · \(s.weakness)",
                       fillColor: RDTheme.accentDim,
                       textColor: RDTheme.accentText)
            }
            Text("\u{201C}\(s.dialogue)\u{201D}")
                .font(.system(size: 15))
                .italic()
                .foregroundStyle(RDTheme.text)
                .fixedSize(horizontal: false, vertical: true)
                .lineSpacing(3)
                .padding(.vertical, 8)
                .padding(.horizontal, 14)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(
                    RoundedRectangle(cornerRadius: 6)
                        .fill(RDTheme.bg)
                        .overlay(RoundedRectangle(cornerRadius: 6).stroke(RDTheme.border, lineWidth: 1))
                )

            // Resistance meter
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text("Resistance")
                        .font(RDTheme.tCaption())
                        .kerning(RDTheme.captionKerning())
                        .textCase(.uppercase)
                        .foregroundStyle(RDTheme.muted)
                    Spacer()
                }
                RDProgressBar(
                    fraction: resistanceFraction,
                    color: RDTheme.red,
                    height: 4
                )
            }
        }
    }

    private var resistanceFraction: Double {
        guard let deployed = game.deployed else { return 1.0 }
        return max(0.0, 1.0 - min(1.0, deployed.pct * 1.3))
    }
}

struct FragmentSlotsView: View {
    @EnvironmentObject var game: GameState

    var body: some View {
        let s = game.currentScenario
        VStack(alignment: .leading, spacing: 8) {
            Text("Construct your response")
                .font(RDTheme.tLabel())
                .kerning(RDTheme.labelKerning())
                .foregroundStyle(RDTheme.muted)

            FlowLayout(spacing: 8) {
                ForEach(Array(s.fragments.enumerated()), id: \.offset) { idx, frag in
                    SlotChip(fragmentIndex: idx, fragment: frag)
                }
            }
        }
    }
}

struct SlotChip: View {
    @EnvironmentObject var game: GameState
    let fragmentIndex: Int
    let fragment: Fragment

    var body: some View {
        let sel = game.selections[fragmentIndex]
        let opt = fragment.options[sel]
        Button {
            game.openEditor(fragmentIndex)
        } label: {
            VStack(alignment: .leading, spacing: 4) {
                Text(fragment.label)
                    .font(RDTheme.tCaption())
                    .kerning(RDTheme.captionKerning())
                    .foregroundStyle(RDTheme.muted)
                Text(opt.text)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(RDTheme.text)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
            }
            .padding(.vertical, 10)
            .padding(.horizontal, 12)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 6)
                    .fill(opt.tags.isEmpty ? RDTheme.bg : RDTheme.accentDim)
                    .overlay(
                        RoundedRectangle(cornerRadius: 6)
                            .stroke(opt.tags.isEmpty ? RDTheme.border : RDTheme.accent.opacity(0.5), lineWidth: 1)
                    )
            )
        }
        .buttonStyle(.plain)
    }
}

struct PowerMeterView: View {
    @EnvironmentObject var game: GameState
    var body: some View {
        let scores = game.computeScores()
        let frac = Double(scores.total) / Double(scores.max)
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .firstTextBaseline) {
                Text("Power")
                    .font(RDTheme.tLabel())
                    .kerning(RDTheme.labelKerning())
                    .foregroundStyle(RDTheme.muted)
                Spacer()
                HStack(spacing: 4) {
                    Text("\(scores.total)")
                        .font(.system(size: 18, weight: .heavy))
                        .foregroundStyle(RDTheme.bright)
                    Text("/ \(scores.max)")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(RDTheme.muted)
                }
            }
            RDProgressBar(fraction: min(1.0, frac), color: RDTheme.accent, height: 6)
            HStack(spacing: 12) {
                StatTriplet(label: "CERT", value: scores.certainty, color: RDTheme.accent)
                StatTriplet(label: "AGGR", value: scores.aggression, color: RDTheme.pink)
                StatTriplet(label: "FRAME", value: scores.framing, color: RDTheme.amber)
                StatTriplet(label: "BONUS", value: scores.bonus, color: RDTheme.green)
            }

            let combos = game.currentCombos()
            if !combos.isEmpty {
                FlowLayout(spacing: 6) {
                    ForEach(combos, id: \.self) { c in
                        RDChip(text: c,
                               fillColor: RDTheme.green.opacity(0.12),
                               textColor: RDTheme.green)
                    }
                }
            }
        }
    }
}

struct StatTriplet: View {
    let label: String
    let value: Int
    let color: Color
    var body: some View {
        VStack(spacing: 2) {
            Text(label)
                .font(.system(size: 9, weight: .semibold))
                .kerning(0.8)
                .foregroundStyle(RDTheme.muted)
            Text("\(value)")
                .font(.system(size: 16, weight: .heavy))
                .foregroundStyle(color)
        }
        .frame(maxWidth: .infinity)
    }
}

// Simple flow layout for chips
struct FlowLayout: Layout {
    var spacing: CGFloat = 6

    /// A piece wider than the row wraps its text. It used to push the whole screen sideways.
    private func fitted(_ view: LayoutSubview, within width: CGFloat) -> CGSize {
        let natural = view.sizeThatFits(.unspecified)
        guard natural.width > width else { return natural }
        return view.sizeThatFits(ProposedViewSize(width: width, height: nil))
    }

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let width = proposal.width ?? .infinity
        var x: CGFloat = 0, y: CGFloat = 0, maxRowHeight: CGFloat = 0, maxWidth: CGFloat = 0
        for sv in subviews {
            let size = fitted(sv, within: width)
            if x + size.width > width && x > 0 {
                y += maxRowHeight + spacing
                x = 0
                maxRowHeight = 0
            }
            x += size.width + spacing
            maxRowHeight = max(maxRowHeight, size.height)
            maxWidth = max(maxWidth, x - spacing)
        }
        return CGSize(width: maxWidth, height: y + maxRowHeight)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let width = bounds.width
        var x: CGFloat = bounds.minX
        var y: CGFloat = bounds.minY
        var maxRowHeight: CGFloat = 0
        for sv in subviews {
            let size = fitted(sv, within: width)
            if x + size.width > bounds.minX + width && x > bounds.minX {
                y += maxRowHeight + spacing
                x = bounds.minX
                maxRowHeight = 0
            }
            sv.place(at: CGPoint(x: x, y: y), proposal: ProposedViewSize(size))
            x += size.width + spacing
            maxRowHeight = max(maxRowHeight, size.height)
        }
    }
}
