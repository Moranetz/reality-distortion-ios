import SwiftUI

@main
struct RealityDistortionApp: App {
    @StateObject private var game: GameState = {
        let g = GameState()
        // Launch-arg phase navigation for screenshot automation. NOT exposed
        // in production UX; controlled via xcrun simctl launch flags.
        let args = ProcessInfo.processInfo.arguments
        if args.contains("-startGame") {
            g.startGame()
            // Select interesting options to populate the slots
            if let idx = args.firstIndex(of: "-scenario"), idx + 1 < args.count,
               let i = Int(args[idx + 1]), i >= 0, i < g.totalScenarios {
                g.loadScenario(i)
            }
            // Pre-select strong options (mix of tagged + max-power) per slot
            for fi in 0..<g.selections.count {
                let opts = g.currentScenario.fragments[fi].options
                // Pick the option with the most tags + highest aggression
                let best = opts.indices.max { a, b in
                    let oa = opts[a], ob = opts[b]
                    return (oa.tags.count, oa.aggression + oa.certainty + oa.framing) <
                           (ob.tags.count, ob.aggression + ob.certainty + ob.framing)
                } ?? 0
                g.selections[fi] = best
            }
            if args.contains("-deployed") {
                g.deploy()
            }
            if args.contains("-openEditor") {
                g.openEditor(2)  // open REFRAME slot
            }
        } else if args.contains("-final") {
            g.startGame()
            // simulate finishing all scenarios with mixed results
            g.dominanceScore = 287
            g.victories = 5
            g.currentScenarioIndex = g.totalScenarios  // triggers final-results
            g.phase = .finalResults
        } else if args.contains("-libraryOpen") {
            g.libraryExpanded = true
        }
        return g
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(game)
                .preferredColorScheme(.dark)
        }
    }
}

struct ContentView: View {
    @EnvironmentObject var game: GameState

    var body: some View {
        ZStack {
            RDTheme.bg.ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    GameHeaderView()
                    switch game.phase {
                    case .intro:
                        IntroView()
                    case .game:
                        GameView()
                    case .finalResults:
                        FinalResultsView()
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 12)
                .padding(.bottom, 32)
                .frame(maxWidth: 720)
                .frame(maxWidth: .infinity)
            }
            // Keeps scrolled text from sliding under the clock.
            .padding(.top, 1)
        }
    }
}

struct GameHeaderView: View {
    var body: some View {
        VStack(spacing: 4) {
            Text("DOMINANCE")
                .font(RDTheme.tDisplay())
                .kerning(RDTheme.displayKerning())
                .foregroundStyle(RDTheme.bright)
            Text("The Reality Distortion Game")
                .font(.system(size: 11, weight: .semibold))
                .kerning(3.0)
                .textCase(.uppercase)
                .foregroundStyle(RDTheme.muted)
        }
        .frame(maxWidth: .infinity)
        .padding(.bottom, 8)
    }
}
