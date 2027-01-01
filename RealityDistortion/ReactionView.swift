import SwiftUI

struct ReactionView: View {
    let result: DeployResult
    let doghouse: Bool

    var body: some View {
        VStack(spacing: 14) {
            Text(result.title)
                .font(Yard.title(34))
                .lineLimit(1)
                .minimumScaleFactor(0.5)
                .foregroundStyle(.white)
                .padding(.horizontal, 20)
                .padding(.vertical, 8)
                .background(RoundedRectangle(cornerRadius: 10).fill(result.outcome == .victory ? Yard.red : Yard.ink))
                .rotationEffect(.degrees(-3))

            if doghouse {
                VStack(spacing: 0) {
                    Image("Doghouse").resizable().scaledToFill()
                        .frame(height: 300)
                        .clipped()
                        .accessibilityLabel("A red doghouse with a sign that says WINNER. Your feet stick out of it.")
                    Text("You won. You sleep here tonight.")
                        .font(Yard.title(21))
                        .frame(maxWidth: .infinity)
                        .padding(14)
                        .background(Yard.cream)
                }
                .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
            }

            Card {
                PushBar(total: result.total, max: result.max)
                Text("Certainty \(result.certainty), aggression \(result.aggression), framing \(result.framing), bonus \(result.bonus)")
                    .font(Yard.words(15))
                if !result.analysis.isEmpty {
                    Text("What you used").font(Yard.title(22)).padding(.top, 4)
                }
                ForEach(result.analysis) { row in
                    VStack(alignment: .leading, spacing: 2) {
                        Text(row.name + (row.count > 1 ? " ×\(row.count)" : "") + (row.targetsWeakness ? ", a weak spot" : ""))
                            .font(Yard.words(17, .bold))
                            .foregroundStyle(row.targetsWeakness ? Yard.red : Yard.ink)
                        Text(row.principle).font(Yard.words(15, .medium))
                    }
                }
            }
        }
    }
}
