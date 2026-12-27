import SwiftUI

struct ReactionView: View {
    @EnvironmentObject var game: GameState
    let result: DeployResult

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Title banner
            VStack(alignment: .leading, spacing: 4) {
                Text(result.title)
                    .font(.system(size: 22, weight: .black))
                    .kerning(2.5)
                    .foregroundStyle(titleColor)
                Text("\(result.total) / \(result.max) power")
                    .font(RDTheme.tLabel())
                    .kerning(RDTheme.labelKerning())
                    .foregroundStyle(RDTheme.muted)
            }

            // NPC reaction quote
            Text("\u{201C}\(result.reaction)\u{201D}")
                .font(.system(size: 15))
                .italic()
                .foregroundStyle(RDTheme.text)
                .fixedSize(horizontal: false, vertical: true)
                .lineSpacing(3)
                .padding(.vertical, 10)
                .padding(.horizontal, 14)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(
                    RoundedRectangle(cornerRadius: 6)
                        .fill(RDTheme.bg)
                        .overlay(RoundedRectangle(cornerRadius: 6).stroke(titleColor.opacity(0.3), lineWidth: 1))
                )

            // Scoring breakdown
            HStack(spacing: 12) {
                StatTriplet(label: "CERT", value: result.certainty, color: RDTheme.accent)
                StatTriplet(label: "AGGR", value: result.aggression, color: RDTheme.pink)
                StatTriplet(label: "FRAME", value: result.framing, color: RDTheme.amber)
                StatTriplet(label: "BONUS", value: result.bonus, color: RDTheme.green)
            }

            // Technique analysis
            if !result.analysis.isEmpty {
                VStack(alignment: .leading, spacing: 10) {
                    Text("Techniques Deployed")
                        .font(RDTheme.tLabel())
                        .kerning(RDTheme.labelKerning())
                        .foregroundStyle(RDTheme.muted)
                    ForEach(result.analysis) { row in
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Text(row.name)
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundStyle(RDTheme.bright)
                                if row.count > 1 {
                                    Text("× \(row.count)")
                                        .font(.system(size: 12, weight: .heavy))
                                        .foregroundStyle(RDTheme.accentText)
                                }
                                if row.targetsWeakness {
                                    Text("· TARGETS WEAKNESS")
                                        .font(RDTheme.tCaption())
                                        .kerning(RDTheme.captionKerning())
                                        .foregroundStyle(RDTheme.green)
                                }
                            }
                            Text(row.principle)
                                .font(.system(size: 12))
                                .foregroundStyle(RDTheme.text.opacity(0.85))
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        .padding(.vertical, 8)
                        .padding(.horizontal, 10)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(
                            RoundedRectangle(cornerRadius: 4).fill(RDTheme.bg)
                        )
                    }
                }
            }

            // Next button
            Button(action: {
                game.nextScenario()
            }) {
                Text(game.currentScenarioIndex + 1 < game.totalScenarios ? "Next Scenario" : "Final Results")
            }
            .buttonStyle(RDPrimaryButtonStyle())
        }
    }

    private var titleColor: Color {
        switch result.outcome {
        case .victory: return RDTheme.green
        case .partial: return RDTheme.amber
        case .defeat: return RDTheme.red
        }
    }
}
