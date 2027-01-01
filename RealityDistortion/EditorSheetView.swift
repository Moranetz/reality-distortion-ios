import SwiftUI

struct EditorSheetView: View {
    @EnvironmentObject var game: GameState
    let fragmentIndex: Int
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        let part = game.currentScenario.fragments[fragmentIndex]
        let field = Dog.of(game.currentScenario.npc).field
        ScrollView {
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Text(part.label.capitalized).font(Yard.title(30)).accessibilityAddTraits(.isHeader)
                    Spacer()
                    Button { dismiss() } label: {
                        Image(systemName: "xmark")
                            .font(.system(size: 17, weight: .bold))
                            .foregroundStyle(.white)
                            .frame(width: 44, height: 44)
                            .background(Circle().fill(Yard.ink))
                    }
                    .accessibilityLabel("Close")
                }
                ForEach(game.optionOrder[fragmentIndex], id: \.self) { i in
                    let on = game.selections[fragmentIndex] == i
                    Button { game.selectOption(fragmentIndex: fragmentIndex, optionIndex: i) } label: {
                        OptionRow(option: part.options[i], isSelected: on)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(part.options[i].spokenLabel)
                    .accessibilityAddTraits(on ? .isSelected : [])
                }
            }
            .foregroundStyle(Yard.ink)
            .padding(16)
        }
        .background(field.ignoresSafeArea())
    }
}

private extension FragmentOption {
    var spokenLabel: String {
        ([text, "certainty \(certainty)", "aggression \(aggression)", "framing \(framing)"] + tags.map(\.displayName))
            .joined(separator: ", ")
    }
}

struct OptionRow: View {
    let option: FragmentOption
    let isSelected: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(option.text)
                .font(Yard.title(20))
                .fixedSize(horizontal: false, vertical: true)
                .multilineTextAlignment(.leading)
            FlowLayout(spacing: 6) {
                Text("Certainty \(option.certainty), aggression \(option.aggression), framing \(option.framing)")
                    .font(Yard.words(15))
                ForEach(option.tags, id: \.self) { tag in
                    Text(tag.displayName.capitalized)
                        .font(Yard.words(14, .bold))
                        .padding(.horizontal, 9)
                        .padding(.vertical, 2)
                        .background(Capsule().fill(Yard.gold))
                }
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(Yard.cream))
        .overlay(RoundedRectangle(cornerRadius: 18, style: .continuous).strokeBorder(Yard.ink, lineWidth: isSelected ? 4 : 0))
    }
}
