import SwiftUI

/// The eight of them, drawn from shapes.
struct Dog {
    enum Ears { case up, bat, flop, long, fold, puff }
    enum Wears { case none, tie, badge, mask, glasses, helmet, whistle, turtleneck, bandage }

    let coat: Color, ear: Color, muzzle: Color
    let ears: Ears
    let wears: Wears
    /// Head width and height, of 200.
    var head = CGSize(width: 104, height: 100)
    var jowls = false
    var tired = false
    var field: Color

    static func of(_ name: String) -> Dog { all[name] ?? all["The Burned Founder"]! }

    private static func c(_ hex: UInt32) -> Color {
        Color(red: Double(hex >> 16 & 255) / 255, green: Double(hex >> 8 & 255) / 255, blue: Double(hex & 255) / 255)
    }

    private static let all: [String: Dog] = [
        "The Skeptical Investor": Dog(coat: c(0xF0D2A2), ear: c(0xC98B4B), muzzle: c(0xFFF6E6), ears: .fold, wears: .tie,
                                      head: CGSize(width: 124, height: 100), jowls: true, field: c(0x35C26B)),
        "The Corporate Gatekeeper": Dog(coat: c(0x2E2A36), ear: c(0x1B1822), muzzle: c(0xB8682C), ears: .up, wears: .badge,
                                        head: CGSize(width: 92, height: 108), field: c(0xFF7B3A)),
        "The Exhausted Partner": Dog(coat: c(0xB9672F), ear: c(0x7A3B18), muzzle: c(0xFFF1DC), ears: .long, wears: .mask,
                                     head: CGSize(width: 98, height: 104), jowls: true, tired: true, field: c(0x9C86FF)),
        "The Expert Critic": Dog(coat: c(0xFFFFFF), ear: c(0xE9E4F2), muzzle: c(0xFFFFFF), ears: .puff, wears: .glasses,
                                 head: CGSize(width: 86, height: 104), field: c(0xFF6FAF)),
        "The Risk-Averse Client": Dog(coat: c(0xE2A45C), ear: c(0xC07E38), muzzle: c(0xFFEBCB), ears: .bat, wears: .helmet,
                                      head: CGSize(width: 104, height: 90), field: c(0x3BB8F5)),
        "The Territorial Manager": Dog(coat: c(0x9A6A3C), ear: c(0x3A2A22), muzzle: c(0x3A2A22), ears: .up, wears: .whistle,
                                       head: CGSize(width: 102, height: 104), field: c(0xFFC21F)),
        "The Visionary CEO": Dog(coat: c(0x5D6B82), ear: c(0x3C475B), muzzle: c(0xFFFFFF), ears: .up, wears: .turtleneck,
                                 head: CGSize(width: 110, height: 104), field: c(0x2FD0C0)),
        "The Burned Founder": Dog(coat: c(0xC9B49A), ear: c(0x6B5644), muzzle: c(0xF2E6D2), ears: .flop, wears: .bandage,
                                  head: CGSize(width: 104, height: 102), field: c(0xFF6A5C)),
    ]
}

struct DogView: View {
    enum Mood { case wary, won, thinking, refused }

    let dog: Dog
    var mood: Mood = .wary
    /// 0 to 1. The harder you push, the further the ears go down.
    var push: Double = 0

    private var line: Color { Yard.ink }
    private var droop: Double {
        switch mood {
        case .wary: push * 0.8
        case .won: 1
        case .thinking: 0.35
        case .refused: 0
        }
    }

    var body: some View {
        GeometryReader { geo in
            drawing
                .frame(width: 200, height: 200)
                .scaleEffect(min(geo.size.width, geo.size.height) / 200)
                .frame(width: geo.size.width, height: geo.size.height)
        }
        .aspectRatio(1, contentMode: .fit)
        .accessibilityHidden(true)
    }

    private var drawing: some View {
        ZStack {
            chest
            Group {
                if dog.ears != .long && dog.ears != .flop && dog.ears != .fold && dog.ears != .puff { bothEars }
                RoundedRectangle(cornerRadius: dog.head.width * 0.48, style: .continuous)
                    .fill(dog.coat)
                    .frame(width: dog.head.width, height: dog.head.height)
                    .position(x: 100, y: 88)
                blaze
                face
                if dog.ears == .long || dog.ears == .flop || dog.ears == .fold || dog.ears == .puff { bothEars }
                onHead
            }
            .rotationEffect(.degrees(mood == .thinking ? 11 : 0), anchor: .bottom)
            .offset(y: mood == .won ? 12 : mood == .refused ? -4 : push * 5)
        }
    }

    // MARK: body

    private var chest: some View {
        ZStack {
            UnevenTop().fill(dog.wears == .turtleneck ? Yard.ink : dog.coat)
                .frame(width: 128, height: 74).position(x: 100, y: 166)
            switch dog.wears {
            case .turtleneck:
                Capsule().fill(Yard.ink).frame(width: 76, height: 24).position(x: 100, y: 136)
                Capsule().fill(.white.opacity(0.18)).frame(width: 66, height: 3).position(x: 100, y: 142)
            case .tie:
                Path { p in
                    p.move(to: CGPoint(x: 92, y: 142)); p.addLine(to: CGPoint(x: 108, y: 142)); p.addLine(to: CGPoint(x: 105, y: 152))
                    p.addLine(to: CGPoint(x: 115, y: 200)); p.addLine(to: CGPoint(x: 85, y: 200)); p.addLine(to: CGPoint(x: 95, y: 152)); p.closeSubpath()
                }.fill(Yard.red)
                collar(.white)
            case .badge:
                collar(Yard.roof)
                RoundedRectangle(cornerRadius: 5).fill(.white).frame(width: 46, height: 30).position(x: 100, y: 176)
                Text("NO").font(.system(size: 20, weight: .black, design: .serif)).foregroundStyle(Yard.red).position(x: 100, y: 176)
                Rectangle().fill(Yard.roof).frame(width: 4, height: 16).position(x: 100, y: 154)
            case .whistle:
                collar(Yard.red)
                Circle().fill(Yard.gold).frame(width: 22, height: 22).position(x: 98, y: 166)
                RoundedRectangle(cornerRadius: 3).fill(Yard.gold).frame(width: 24, height: 10).position(x: 112, y: 160)
                Circle().fill(line).frame(width: 7, height: 7).position(x: 98, y: 166)
            case .glasses: collar(Yard.red)
            case .helmet: collar(.white)
            case .mask, .bandage, .none: collar(Yard.red)
            }
        }
    }

    private func collar(_ color: Color) -> some View {
        Capsule().fill(color).frame(width: 78, height: 13).position(x: 100, y: 142)
    }

    // MARK: ears

    private var bothEars: some View {
        ZStack {
            oneEar
            oneEar.scaleEffect(x: -1)
        }
    }

    @ViewBuilder private var oneEar: some View {
        let w = dog.head.width / 2, top = 88 - dog.head.height / 2
        switch dog.ears {
        case .up:
            ZStack {
                Leaf().fill(dog.ear).frame(width: 36, height: 62)
                Leaf().fill(Color(red: 1, green: 0.66, blue: 0.62)).frame(width: 16, height: 34).offset(y: 8)
            }
            .rotationEffect(.degrees(-10 - droop * 62), anchor: .bottom)
            .position(x: 100 - w * 0.6, y: top - 8)
        case .bat:
            ZStack {
                Leaf().fill(dog.ear).frame(width: 52, height: 70)
                Leaf().fill(Color(red: 1, green: 0.7, blue: 0.64)).frame(width: 28, height: 44).offset(y: 6)
            }
            .rotationEffect(.degrees(-32 - droop * 50), anchor: .bottom)
            .position(x: 100 - w * 0.72, y: top + 2)
        case .fold:
            Leaf().fill(dog.ear).frame(width: 34, height: 40)
                .rotationEffect(.degrees(-118 - droop * 42), anchor: .bottom)
                .position(x: 100 - w * 0.7, y: top - 4)
        case .flop:
            Capsule().fill(dog.ear).frame(width: 32, height: 66)
                .rotationEffect(.degrees(38 - droop * 30), anchor: .top)
                .position(x: 100 - w * 0.78, y: top + 42)
        case .long:
            Capsule().fill(dog.ear).frame(width: 36, height: 104)
                .rotationEffect(.degrees(14 - droop * 12), anchor: .top)
                .position(x: 100 - w * 0.92, y: top + 64)
        case .puff:
            ZStack {
                Circle().frame(width: 40, height: 40).offset(y: -14)
                Circle().frame(width: 46, height: 46).offset(y: 10)
                Circle().frame(width: 30, height: 30).offset(x: -12, y: 2)
            }
            .foregroundStyle(dog.ear)
            .offset(y: droop * 12)
            .position(x: 100 - w * 1.06, y: top + 48)
        }
    }

    // MARK: face

    @ViewBuilder private var blaze: some View {
        if dog.wears == .turtleneck {
            // A husky's mask.
            Path { p in
                p.move(to: CGPoint(x: 100, y: 58))
                p.addCurve(to: CGPoint(x: 150, y: 100), control1: CGPoint(x: 112, y: 76), control2: CGPoint(x: 148, y: 62))
                p.addCurve(to: CGPoint(x: 50, y: 100), control1: CGPoint(x: 146, y: 150), control2: CGPoint(x: 54, y: 150))
                p.addCurve(to: CGPoint(x: 100, y: 58), control1: CGPoint(x: 52, y: 62), control2: CGPoint(x: 88, y: 76))
            }.fill(.white)
        } else if dog.wears == .badge {
            ForEach([-1.0, 1.0], id: \.self) { s in
                Ellipse().fill(dog.muzzle).frame(width: 13, height: 9).position(x: 100 + s * 19, y: 62)
            }
        } else if dog.wears == .bandage {
            Ellipse().fill(dog.ear.opacity(0.75)).frame(width: 42, height: 46).position(x: 124, y: 78)
        }
    }

    private var face: some View {
        ZStack {
            Ellipse().fill(dog.muzzle).frame(width: dog.jowls ? 78 : 56, height: 48).position(x: 100, y: 112)
            if dog.jowls {
                ForEach([-1.0, 1.0], id: \.self) { s in
                    Ellipse().fill(dog.muzzle).frame(width: 40, height: 44).position(x: 100 + s * 22, y: 122)
                }
            }
            eye(-1); eye(1)
            brow(-1); brow(1)
            Nose().fill(line).frame(width: 27, height: 19).position(x: 100, y: 101)
            Ellipse().fill(.white.opacity(0.6)).frame(width: 8, height: 4).position(x: 95, y: 96)
            mouth
        }
    }

    private func eye(_ side: CGFloat) -> some View {
        let down: CGFloat = mood == .won ? 5 : 0
        let gap: CGFloat = dog.ears == .bat ? 27 : 22
        let size: CGFloat = dog.ears == .bat ? 30 : 24
        let pupil: Color = dog.wears == .turtleneck ? Color(red: 0.1, green: 0.55, blue: 0.95) : line
        // Lids: a tired dog's stay half shut.
        let lid: CGFloat = mood == .won ? 0.5 : dog.tired ? 0.45 : mood == .refused ? 0.28 : 0.06
        return ZStack(alignment: .top) {
            Circle().fill(.white)
            Circle().fill(pupil).frame(width: size * 0.62).offset(y: size * 0.2 + down)
            Circle().fill(line).frame(width: size * 0.34).offset(y: size * 0.34 + down)
            Circle().fill(.white).frame(width: size * 0.2).offset(x: -size * 0.12, y: size * 0.26 + down)
            Rectangle().fill(dog.wears == .badge ? dog.muzzle : dog.ear).frame(height: size * lid)
        }
        .frame(width: size, height: size)
        .clipShape(Circle())
        .overlay(Circle().stroke(line, lineWidth: 2.5))
        .position(x: 100 + side * gap, y: 80)
    }

    private func brow(_ side: CGFloat) -> some View {
        let tilt: Double, lift: CGFloat
        switch mood {
        case .wary: tilt = dog.tired || dog.ears == .bat ? -14 : 12 - push * 20; lift = 0
        case .won: tilt = -22; lift = -2
        case .thinking: tilt = side < 0 ? 4 : -12; lift = side < 0 ? 0 : -7
        case .refused: tilt = 26; lift = 4
        }
        return Capsule().fill(dog.wears == .badge ? dog.muzzle : line)
            .frame(width: 25, height: 6)
            .rotationEffect(.degrees(side < 0 ? tilt : -tilt))
            .position(x: 100 + side * 24, y: 60 + lift)
    }

    @ViewBuilder private var mouth: some View {
        let pen = StrokeStyle(lineWidth: 4, lineCap: .round, lineJoin: .round)
        let ink = dog.wears == .whistle ? Color(red: 0.95, green: 0.85, blue: 0.7) : line
        switch mood {
        case .refused:
            RoundedRectangle(cornerRadius: 8).fill(line).frame(width: 44, height: 19).position(x: 100, y: 125)
            Path { p in
                for i in 0..<4 {
                    let x = 81 + CGFloat(i) * 9.5
                    p.move(to: CGPoint(x: x, y: 117)); p.addLine(to: CGPoint(x: x + 9.5, y: 117)); p.addLine(to: CGPoint(x: x + 4.7, y: 127)); p.closeSubpath()
                }
            }.fill(.white)
        case .won:
            Path { p in
                p.move(to: CGPoint(x: 100, y: 110)); p.addLine(to: CGPoint(x: 100, y: 118))
                p.move(to: CGPoint(x: 84, y: 128)); p.addQuadCurve(to: CGPoint(x: 116, y: 128), control: CGPoint(x: 100, y: 114))
            }.stroke(ink, style: pen)
        case .thinking:
            Path { p in
                p.move(to: CGPoint(x: 100, y: 110)); p.addLine(to: CGPoint(x: 100, y: 120))
                p.move(to: CGPoint(x: 86, y: 123)); p.addLine(to: CGPoint(x: 115, y: 119))
            }.stroke(ink, style: pen)
        case .wary:
            Path { p in
                p.move(to: CGPoint(x: 100, y: 110)); p.addLine(to: CGPoint(x: 100, y: 118))
                p.move(to: CGPoint(x: 82, y: 120)); p.addQuadCurve(to: CGPoint(x: 100, y: 118), control: CGPoint(x: 91, y: 128))
                p.addQuadCurve(to: CGPoint(x: 118, y: 120), control: CGPoint(x: 109, y: 128))
            }.stroke(ink, style: pen)
        }
    }

    // MARK: things on the head

    @ViewBuilder private var onHead: some View {
        let top = 88 - dog.head.height / 2
        switch dog.wears {
        case .glasses:
            ZStack {
                Circle().stroke(Yard.red, lineWidth: 5).frame(width: 36, height: 36).position(x: 77, y: 80)
                Circle().stroke(Yard.red, lineWidth: 5).frame(width: 36, height: 36).position(x: 123, y: 80)
                Rectangle().fill(Yard.red).frame(width: 11, height: 5).position(x: 100, y: 78)
                // The topknot.
                Circle().fill(dog.ear).frame(width: 46, height: 46).position(x: 100, y: top - 6)
                Circle().fill(dog.ear).frame(width: 34, height: 34).position(x: 78, y: top + 5)
                Circle().fill(dog.ear).frame(width: 34, height: 34).position(x: 122, y: top + 5)
            }
        case .helmet:
            ZStack {
                Path { p in
                    p.move(to: CGPoint(x: 50, y: top + 20))
                    p.addCurve(to: CGPoint(x: 150, y: top + 20), control1: CGPoint(x: 52, y: top - 38), control2: CGPoint(x: 148, y: top - 38))
                    p.closeSubpath()
                }.fill(Yard.red)
                ForEach([-26.0, 0, 26], id: \.self) { x in
                    Capsule().fill(.white).frame(width: 9, height: 26).rotationEffect(.degrees(x * 0.7)).position(x: 100 + x, y: top - 4 + abs(x) * 0.16)
                }
                Capsule().fill(line).frame(width: 106, height: 7).position(x: 100, y: top + 20)
            }
        case .mask:
            ZStack {
                Capsule().fill(Yard.roof).frame(width: 92, height: 24).position(x: 100, y: top + 10)
                ForEach([-1.0, 1.0], id: \.self) { s in
                    Path { p in
                        p.move(to: CGPoint(x: 0, y: 0)); p.addQuadCurve(to: CGPoint(x: 20, y: 0), control: CGPoint(x: 10, y: 10))
                    }.stroke(.white, style: StrokeStyle(lineWidth: 3, lineCap: .round)).frame(width: 20, height: 8).position(x: 100 + s * 20, y: top + 11)
                }
            }
        case .bandage:
            ZStack {
                ForEach([38.0, -38], id: \.self) { a in
                    Capsule().fill(Color(red: 1, green: 0.84, blue: 0.68)).frame(width: 36, height: 12).rotationEffect(.degrees(a)).position(x: 82, y: top + 14)
                }
                // Still smoking a little.
                ForEach([0.0, 1, 2], id: \.self) { i in
                    Circle().fill(Yard.ink.opacity(0.5 - i * 0.13)).frame(width: 11 + i * 6).position(x: 120 + i * 7, y: top - 3 - i * 13)
                }
            }
        default: EmptyView()
        }
    }
}

private struct Leaf: Shape {
    func path(in r: CGRect) -> Path {
        Path { p in
            p.move(to: CGPoint(x: r.minX, y: r.maxY))
            p.addQuadCurve(to: CGPoint(x: r.midX, y: r.minY), control: CGPoint(x: r.minX - r.width * 0.06, y: r.midY * 0.8))
            p.addQuadCurve(to: CGPoint(x: r.maxX, y: r.maxY), control: CGPoint(x: r.maxX + r.width * 0.06, y: r.midY * 0.8))
            p.closeSubpath()
        }
    }
}

private struct Nose: Shape {
    func path(in r: CGRect) -> Path {
        Path { p in
            p.move(to: CGPoint(x: r.minX, y: r.minY + r.height * 0.35))
            p.addCurve(to: CGPoint(x: r.maxX, y: r.minY + r.height * 0.35), control1: CGPoint(x: r.minX, y: r.minY - 4), control2: CGPoint(x: r.maxX, y: r.minY - 4))
            p.addCurve(to: CGPoint(x: r.midX, y: r.maxY), control1: CGPoint(x: r.maxX, y: r.midY + 4), control2: CGPoint(x: r.midX + 5, y: r.maxY))
            p.addCurve(to: CGPoint(x: r.minX, y: r.minY + r.height * 0.35), control1: CGPoint(x: r.midX - 5, y: r.maxY), control2: CGPoint(x: r.minX, y: r.midY + 4))
        }
    }
}

private struct UnevenTop: Shape {
    func path(in r: CGRect) -> Path {
        Path { p in
            p.move(to: CGPoint(x: r.minX, y: r.maxY))
            p.addCurve(to: CGPoint(x: r.maxX, y: r.maxY), control1: CGPoint(x: r.minX + 10, y: r.minY - 18), control2: CGPoint(x: r.maxX - 10, y: r.minY - 18))
            p.closeSubpath()
        }
    }
}
