import SwiftUI

struct IntroView: View {
    @EnvironmentObject var game: GameState

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                VStack(spacing: 8) {
                    Text("Reality Distortion")
                        .font(Yard.title(42))
                        .minimumScaleFactor(0.7)
                        .accessibilityAddTraits(.isHeader)
                    Text("Eight dogs disagree with you. Push until they give in.")
                        .font(Yard.words(19))
                }
                .multilineTextAlignment(.center)
                .foregroundStyle(.white)
                .padding(.horizontal, 20)
                .padding(.top, 18)

                Image("Doghouse")
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: 480)
                    .padding(.top, -24)
                    .zIndex(-1)
                    .accessibilityLabel("A red doghouse. The sign says WINNER, and two feet in socks stick out of the door.")

                Card {
                    Text("How you push").font(Yard.title(24))
                    ForEach(TechniqueLibrary.entries, id: \.name) { entry in
                        VStack(alignment: .leading, spacing: 2) {
                            Text(entry.name).font(Yard.words(17, .bold))
                            Text(entry.principle).font(Yard.words(15, .medium))
                        }
                    }
                }
                .padding(16)
                .frame(maxWidth: 560)
            }
            .frame(maxWidth: .infinity)
        }
        .background(LinearGradient(stops: [.init(color: Yard.lawn, location: 0.5), .init(color: Yard.lawnLow, location: 0.5)], startPoint: .top, endPoint: .bottom).ignoresSafeArea())
        .safeAreaInset(edge: .bottom) {
            Button("Meet the first one") { game.startGame() }
                .buttonStyle(YardButtonStyle())
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .frame(maxWidth: 560)
                .frame(maxWidth: .infinity)
                .background(Yard.lawnLow)
        }
    }
}
