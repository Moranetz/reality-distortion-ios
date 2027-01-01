import SwiftUI

enum Yard {
    static let ink = Color(red: 0.10, green: 0.07, blue: 0.10)
    static let cream = Color(red: 1.0, green: 0.98, blue: 0.93)
    static let paper = Color(red: 0.95, green: 0.90, blue: 0.80)
    static let red = Color(red: 0.90, green: 0.11, blue: 0.08)
    static let roof = Color(red: 0.13, green: 0.18, blue: 0.68)
    static let gold = Color(red: 1.0, green: 0.76, blue: 0.10)
    /// The top and bottom of the lawn in the doghouse picture.
    static let lawn = Color(red: 0.475, green: 0.604, blue: 0.0)
    static let lawnLow = Color(red: 0.616, green: 0.706, blue: 0.106)

    static func title(_ size: CGFloat) -> Font { .system(size: size, weight: .black, design: .serif) }
    static func words(_ size: CGFloat, _ weight: Font.Weight = .semibold) -> Font { .system(size: size, weight: weight, design: .rounded) }
}

/// The big button at the bottom of every screen.
struct YardButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(Yard.words(19, .bold))
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity, minHeight: 56)
            .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(Yard.ink))
            .scaleEffect(configuration.isPressed ? 0.97 : 1)
            .animation(.spring(response: 0.25, dampingFraction: 0.7), value: configuration.isPressed)
    }
}

struct Card<Content: View>: View {
    @ViewBuilder let content: Content
    var body: some View {
        VStack(alignment: .leading, spacing: 12) { content }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(RoundedRectangle(cornerRadius: 22, style: .continuous).fill(Yard.cream))
            .foregroundStyle(Yard.ink)
    }
}

/// What the dog says, with a tail pointing up at it.
struct Bubble: View {
    let text: String
    var body: some View {
        Text(text)
            .font(Yard.words(17))
            .foregroundStyle(Yard.ink)
            .fixedSize(horizontal: false, vertical: true)
            .padding(.horizontal, 16)
            .padding(.vertical, 13)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(RoundedRectangle(cornerRadius: 20, style: .continuous).fill(.white))
            .overlay(alignment: .top) {
                Tail().fill(.white).frame(width: 30, height: 18).offset(y: -16)
            }
    }

    private struct Tail: Shape {
        func path(in r: CGRect) -> Path {
            Path { p in
                p.move(to: CGPoint(x: r.minX, y: r.maxY))
                p.addQuadCurve(to: CGPoint(x: r.midX, y: r.minY), control: CGPoint(x: r.midX - 2, y: r.maxY - 4))
                p.addQuadCurve(to: CGPoint(x: r.maxX, y: r.maxY), control: CGPoint(x: r.midX + 6, y: r.maxY - 2))
                p.closeSubpath()
            }
        }
    }
}

/// How hard you're pushing, and the line where the dog gives in.
struct PushBar: View {
    let total: Int
    let max: Int
    private var share: Double { min(1, Double(total) / Double(max)) }
    private var need: Int { Int((Double(max) * 0.7).rounded(.up)) }

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(Yard.paper)
                    Capsule().fill(share >= 0.7 ? Yard.red : Yard.roof).frame(width: Swift.max(20, geo.size.width * share))
                    Rectangle().fill(Yard.ink).frame(width: 4, height: 30).offset(x: geo.size.width * 0.7 - 2)
                }
            }
            .frame(height: 20)
            .padding(.vertical, 5)
            HStack {
                Text("Push \(total)").monospacedDigit()
                Spacer()
                Text(total >= need ? "Enough to win" : "\(need) wins")
            }
            .font(Yard.words(15, .bold))
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Push \(total). \(need) wins.")
    }
}
