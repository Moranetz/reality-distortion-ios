import SwiftUI

struct FinalResultsView: View {
    @EnvironmentObject var game: GameState

    var body: some View {
        RDCard {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 6) {
                    Text(titleText.uppercased())
                        .font(.system(size: 28, weight: .black))
                        .kerning(3.0)
                        .foregroundStyle(titleColor)
                    Text(verdictText)
                        .font(.system(size: 14))
                        .foregroundStyle(RDTheme.text)
                        .fixedSize(horizontal: false, vertical: true)
                }

                HStack(spacing: 12) {
                    RDStatPill(label: "Total Score", value: "\(game.dominanceScore)")
                    RDStatPill(label: "Victories", value: "\(game.victories) / \(game.totalScenarios)")
                }

                Button(action: {
                    game.reset()
                }) {
                    Text("Replay")
                }
                .buttonStyle(RDPrimaryButtonStyle())
            }
        }
    }

    private var titleText: String {
        let v = game.victories
        let total = game.totalScenarios
        if v == total { return "Reality Distorted" }
        if Double(v) / Double(total) >= 0.625 { return "Dominant" }
        if Double(v) / Double(total) >= 0.375 { return "Calibrated" }
        if v >= 1 { return "Apprentice" }
        return "Resisted"
    }

    private var verdictText: String {
        let v = game.victories
        let total = game.totalScenarios
        switch v {
        case total:
            return "Every frame held. Every NPC accepted your reality. You did not just persuade — you replaced the conversation's premise."
        case let n where Double(n) / Double(total) >= 0.625:
            return "You shaped most of the room. The few resisters you'll meet again; their objections will sharpen, not hold."
        case let n where Double(n) / Double(total) >= 0.375:
            return "Mixed control. You moved decisions you weren't expected to move, and lost a few you should have won. Replay and match your lines to the weakness shown beside each name."
        case 1...:
            return "Partial penetration. Most NPCs held their frame. Watch which bonuses light up under Power as you choose."
        default:
            return "Resisted across the board. The frame you brought did not match what each NPC was defending. Open the technique library before you start again."
        }
    }

    private var titleColor: Color {
        let frac = Double(game.victories) / Double(game.totalScenarios)
        switch frac {
        case 0.999...: return RDTheme.green
        case 0.625...: return RDTheme.accent
        case 0.375...: return RDTheme.amber
        case 0.001...: return RDTheme.pink
        default: return RDTheme.red
        }
    }
}
