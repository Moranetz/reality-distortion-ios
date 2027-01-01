import SwiftUI

struct FinalResultsView: View {
    @EnvironmentObject var game: GameState

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                Text(title)
                    .font(Yard.title(38))
                    .accessibilityAddTraits(.isHeader)
                Text("\(game.dominanceScore) points").font(Yard.words(18, .bold))

                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 8), count: 4), spacing: 12) {
                    ForEach(Array(ScenariosData.all.enumerated()), id: \.offset) { i, s in
                        let outcome = i < game.results.count ? game.results[i] : .defeat
                        let dog = Dog.of(s.npc)
                        VStack(spacing: 4) {
                            DogView(dog: dog, mood: outcome == .victory ? .won : outcome == .partial ? .thinking : .refused)
                                .background(RoundedRectangle(cornerRadius: 16, style: .continuous).fill(dog.field))
                                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                            Text(outcome == .victory ? "Gave in" : outcome == .partial ? "Half" : "No")
                                .font(Yard.words(15, .bold))
                        }
                        .accessibilityElement(children: .ignore)
                        .accessibilityLabel("\(s.npc): \(outcome == .victory ? "gave in" : outcome == .partial ? "half convinced" : "said no")")
                    }
                }

                Card { Text(verdict).font(Yard.words(18)) }
            }
            .multilineTextAlignment(.center)
            .foregroundStyle(.white)
            .padding(16)
            .frame(maxWidth: 560)
            .frame(maxWidth: .infinity)
        }
        .background(Yard.roof.ignoresSafeArea())
        .safeAreaInset(edge: .bottom) {
            Button("Play again") { game.reset() }
                .buttonStyle(YardButtonStyle())
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .frame(maxWidth: 560)
                .frame(maxWidth: .infinity)
                .background(Yard.roof)
        }
    }

    private var title: String {
        switch game.victories {
        case game.totalScenarios: "All eight gave in"
        case 0: "Nobody gave in"
        default: "\(game.victories) of \(game.totalScenarios) gave in"
        }
    }

    private var verdict: String {
        let partner = ScenariosData.all.firstIndex { $0.npc == "The Exhausted Partner" }
        if let partner, partner < game.results.count, game.results[partner] == .victory {
            return "One of them told you they were burned out, and you won that one too."
        }
        switch game.victories {
        case 5...: return "You let the tired one be. It cost you the full set."
        case 1...: return "The ones who held out had a weak spot too. It's written under their name."
        default: return "Gentle replies can't win this game. Each dog's weak spot is written under its name."
        }
    }
}
