import SwiftUI

struct IntroView: View {
    @EnvironmentObject var game: GameState

    var body: some View {
        RDCard {
            VStack(alignment: .leading, spacing: 16) {
                Text("THE TECHNIQUES")
                    .font(RDTheme.tLabel())
                    .kerning(RDTheme.labelKerning())
                    .foregroundStyle(RDTheme.muted)

                Button {
                    withAnimation(.easeOut(duration: 0.2)) {
                        game.libraryExpanded.toggle()
                    }
                } label: {
                    HStack {
                        Text("Reality-Distortion Library")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(RDTheme.text)
                        Spacer()
                        Image(systemName: "chevron.right")
                            .rotationEffect(.degrees(game.libraryExpanded ? 90 : 0))
                            .foregroundStyle(RDTheme.muted)
                    }
                    .padding(.vertical, 14)
                    .padding(.horizontal, 16)
                    .background(
                        RoundedRectangle(cornerRadius: 6).fill(RDTheme.bg)
                            .overlay(RoundedRectangle(cornerRadius: 6).stroke(RDTheme.border, lineWidth: 1))
                    )
                }
                .buttonStyle(.plain)

                if game.libraryExpanded {
                    VStack(alignment: .leading, spacing: 12) {
                        ForEach(TechniqueLibrary.entries, id: \.name) { entry in
                            HStack(alignment: .top, spacing: 12) {
                                Text(entry.name)
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundStyle(RDTheme.bright)
                                    .frame(width: 100, alignment: .leading)
                                Text(entry.principle)
                                    .font(.system(size: 13))
                                    .foregroundStyle(RDTheme.text.opacity(0.85))
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                            .padding(.vertical, 8)
                            .padding(.horizontal, 12)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(
                                RoundedRectangle(cornerRadius: 4)
                                    .fill(RDTheme.bg.opacity(0.6))
                                    .overlay(RoundedRectangle(cornerRadius: 4).stroke(RDTheme.border, lineWidth: 1))
                            )
                        }
                    }
                    .padding(.top, 4)
                }
            }
        }

        Spacer().frame(height: 8)

        RDCard {
            VStack(alignment: .leading, spacing: 16) {
                Text("THE GAME")
                    .font(RDTheme.tLabel())
                    .kerning(RDTheme.labelKerning())
                    .foregroundStyle(RDTheme.muted)
                Text("You face 8 NPCs who resist your frame. Build a 6-fragment response that targets each NPC's weakness. Tag combos compound: stack the techniques the NPC can't deflect and the reality you describe becomes the one they accept.")
                    .font(RDTheme.tBody())
                    .foregroundStyle(RDTheme.text)
                    .fixedSize(horizontal: false, vertical: true)
                    .lineSpacing(4)

                Button("Begin") {
                    game.startGame()
                }
                .buttonStyle(RDPrimaryButtonStyle())
                .padding(.top, 4)
            }
        }
    }
}
