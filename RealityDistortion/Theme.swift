import SwiftUI

enum RDTheme {
    static let bg = Color(red: 0x0a/255.0, green: 0x0a/255.0, blue: 0x0f/255.0)
    static let surface = Color(red: 0x14/255.0, green: 0x14/255.0, blue: 0x19/255.0)
    static let border = Color(red: 0x27/255.0, green: 0x27/255.0, blue: 0x2a/255.0)
    static let muted = Color(red: 0x8b/255.0, green: 0x8b/255.0, blue: 0x95/255.0)
    static let text = Color(red: 0xd4/255.0, green: 0xd4/255.0, blue: 0xd8/255.0)
    static let bright = Color(red: 0xf4/255.0, green: 0xf4/255.0, blue: 0xf5/255.0)
    static let accent = Color(red: 0x8b/255.0, green: 0x5c/255.0, blue: 0xf6/255.0)
    /// The accent, light enough to read as small text.
    static let accentText = Color(red: 0xa7/255.0, green: 0x8b/255.0, blue: 0xfa/255.0)
    static let accentDim = Color(red: 0x8b/255.0, green: 0x5c/255.0, blue: 0xf6/255.0, opacity: 0.12)
    static let pink = Color(red: 0xec/255.0, green: 0x48/255.0, blue: 0x99/255.0)
    static let green = Color(red: 0x22/255.0, green: 0xc5/255.0, blue: 0x5e/255.0)
    static let amber = Color(red: 0xea/255.0, green: 0xb3/255.0, blue: 0x08/255.0)
    static let red = Color(red: 0xef/255.0, green: 0x44/255.0, blue: 0x44/255.0)

    static let cardRadius: CGFloat = 8

    // Typography helpers
    static func tDisplay() -> Font { .system(size: 32, weight: .black, design: .default) }
    static func tHeading() -> Font { .system(size: 20, weight: .bold, design: .default) }
    static func tBody() -> Font { .system(size: 16, weight: .regular, design: .default) }
    static func tLabel() -> Font { .system(size: 12, weight: .semibold, design: .default) }
    static func tCaption() -> Font { .system(size: 10, weight: .semibold, design: .default) }
    static func tMono() -> Font { .system(size: 14, weight: .regular, design: .monospaced) }

    static func displayKerning() -> Double { 3.0 }
    static func labelKerning() -> Double { 1.5 }
    static func captionKerning() -> Double { 1.0 }
}

// Card wrapper matching HTML .card { background: surface; border; radius: 8; padding: 28; margin-bottom: 16 }
struct RDCard<Content: View>: View {
    let content: () -> Content
    init(@ViewBuilder content: @escaping () -> Content) { self.content = content }
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            content()
        }
        .padding(24)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: RDTheme.cardRadius)
                .fill(RDTheme.surface)
                .overlay(
                    RoundedRectangle(cornerRadius: RDTheme.cardRadius)
                        .stroke(RDTheme.border, lineWidth: 1)
                )
        )
    }
}

// Stat pill matching .stat-pill
struct RDStatPill: View {
    let label: String
    let value: String
    var body: some View {
        VStack(alignment: .center, spacing: 6) {
            Text(label.uppercased())
                .font(RDTheme.tLabel())
                .kerning(RDTheme.labelKerning())
                .foregroundStyle(RDTheme.muted)
            Text(value)
                .font(.system(size: 22, weight: .heavy))
                .foregroundStyle(RDTheme.bright)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .background(
            RoundedRectangle(cornerRadius: 6)
                .fill(RDTheme.bg)
                .overlay(
                    RoundedRectangle(cornerRadius: 6)
                        .stroke(RDTheme.border, lineWidth: 1)
                )
        )
    }
}

// Progress bar matching .progress-track + .progress-fill
struct RDProgressBar: View {
    let fraction: Double  // 0...1
    var color: Color = RDTheme.accent
    var height: CGFloat = 4
    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: height / 2).fill(RDTheme.border)
                RoundedRectangle(cornerRadius: height / 2)
                    .fill(color)
                    .frame(width: max(0, min(1, fraction)) * geo.size.width)
                    .animation(.easeOut(duration: 0.4), value: fraction)
            }
        }
        .frame(height: height)
    }
}

// Button styles matching .btn / .btn-primary
struct RDPrimaryButtonStyle: ButtonStyle {
    var enabled: Bool = true
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 14, weight: .bold))
            .kerning(1.5)
            .textCase(.uppercase)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity, minHeight: 48)
            .background(
                RoundedRectangle(cornerRadius: RDTheme.cardRadius)
                    .fill(enabled ? RDTheme.accent : RDTheme.muted.opacity(0.4))
            )
            .opacity(configuration.isPressed ? 0.85 : 1.0)
            .scaleEffect(configuration.isPressed ? 0.99 : 1.0)
            .animation(.easeOut(duration: 0.08), value: configuration.isPressed)
    }
}

struct RDSecondaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 13, weight: .semibold))
            .foregroundStyle(RDTheme.text)
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(
                RoundedRectangle(cornerRadius: 6)
                    .stroke(RDTheme.border, lineWidth: 1)
                    .background(RoundedRectangle(cornerRadius: 6).fill(RDTheme.surface))
            )
            .opacity(configuration.isPressed ? 0.85 : 1.0)
    }
}

struct RDChip: View {
    let text: String
    var fillColor: Color = RDTheme.accentDim
    var textColor: Color = RDTheme.accentText
    var body: some View {
        Text(text)
            .font(RDTheme.tCaption())
            .kerning(RDTheme.captionKerning())
            .textCase(.uppercase)
            .foregroundStyle(textColor)
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(
                RoundedRectangle(cornerRadius: 4).fill(fillColor)
            )
    }
}
