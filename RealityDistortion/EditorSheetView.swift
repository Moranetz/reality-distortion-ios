import SwiftUI

struct EditorSheetView: View {
    @EnvironmentObject var game: GameState
    let fragmentIndex: Int
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        let fragment = game.currentScenario.fragments[fragmentIndex]
        ZStack {
            RDTheme.bg.ignoresSafeArea()
            VStack(alignment: .leading, spacing: 0) {
                HStack {
                    Text(fragment.label.uppercased())
                        .font(RDTheme.tLabel())
                        .kerning(RDTheme.labelKerning())
                        .foregroundStyle(RDTheme.accentText)
                    Spacer()
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(RDTheme.muted)
                            .padding(8)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 12)
                .padding(.bottom, 8)

                ScrollView {
                    VStack(spacing: 10) {
                        ForEach(game.optionOrder[fragmentIndex], id: \.self) { idx in
                            // A Button, so VoiceOver and Switch Control can choose a line.
                            Button {
                                game.selectOption(fragmentIndex: fragmentIndex, optionIndex: idx)
                            } label: {
                                OptionRow(
                                    option: fragment.options[idx],
                                    isSelected: game.selections[fragmentIndex] == idx
                                )
                            }
                            .buttonStyle(.plain)
                            .accessibilityLabel(fragment.options[idx].spokenLabel)
                            .accessibilityAddTraits(game.selections[fragmentIndex] == idx ? .isSelected : [])
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                }
            }
        }
        .preferredColorScheme(.dark)
    }
}

private extension FragmentOption {
    /// The badges say C, A and F; out loud they need their names.
    var spokenLabel: String {
        ([text, "certainty \(certainty)", "aggression \(aggression)", "framing \(framing)"] + tags.map(\.displayName))
            .joined(separator: ", ")
    }
}

struct OptionRow: View {
    let option: FragmentOption
    let isSelected: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(option.text)
                .font(.system(size: 15))
                .foregroundStyle(RDTheme.text)
                .fixedSize(horizontal: false, vertical: true)
                .multilineTextAlignment(.leading)
                .frame(maxWidth: .infinity, alignment: .leading)

            HStack(spacing: 6) {
                MetricBadge(label: "C", value: option.certainty)
                MetricBadge(label: "A", value: option.aggression)
                MetricBadge(label: "F", value: option.framing)
                Spacer(minLength: 8)
                ForEach(option.tags, id: \.self) { tag in
                    RDChip(text: tag.displayName,
                           fillColor: RDTheme.accentDim,
                           textColor: RDTheme.accentText)
                }
            }
        }
        .padding(.vertical, 12)
        .padding(.horizontal, 14)
        .background(
            RoundedRectangle(cornerRadius: 6)
                .fill(isSelected ? RDTheme.accent.opacity(0.18) : RDTheme.surface)
                .overlay(
                    RoundedRectangle(cornerRadius: 6)
                        .stroke(isSelected ? RDTheme.accent : RDTheme.border, lineWidth: 1)
                )
        )
    }
}

struct MetricBadge: View {
    let label: String
    let value: Int
    var body: some View {
        HStack(spacing: 4) {
            Text(label)
                .font(.system(size: 9, weight: .semibold))
                .foregroundStyle(RDTheme.muted)
            Text("\(value)")
                .font(.system(size: 11, weight: .heavy))
                .foregroundStyle(RDTheme.text)
        }
        .padding(.horizontal, 6)
        .padding(.vertical, 3)
        .background(
            RoundedRectangle(cornerRadius: 3).fill(RDTheme.bg)
        )
    }
}
