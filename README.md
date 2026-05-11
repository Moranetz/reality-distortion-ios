# Reality Distortion · iOS

> A persuasion-training game. Eight named NPCs resist your frame. You compose a six-fragment response targeting each NPC's documented weakness using six named persuasion mechanisms (Reframe · Scarcity · Binary · Inevitability · Logic · Synergy). The scoring engine rewards stacking the technique the NPC can't deflect.

**Status:** iOS 16.0+ · SwiftUI · sim-validated · App Store submission in flight.

<p align="center">
  <img src="fastlane/screenshots/en-US/1-intro.png" width="22%" alt="Intro screen">
  <img src="fastlane/screenshots/en-US/2-game.png" width="22%" alt="Game screen with NPC + six fragment slots">
  <img src="fastlane/screenshots/en-US/3-editor.png" width="22%" alt="Per-slot option picker">
  <img src="fastlane/screenshots/en-US/4-dominated.png" width="22%" alt="Post-deploy reaction + analysis">
</p>

---

## What this is

The persuasion-and-influence literature has six well-documented mechanisms that shift how people interpret the same set of facts:

- **Reframe** — Kahneman's evaluative-frame shift
- **Scarcity** — loss aversion (Cialdini #6); losses feel 2× equivalent gains
- **Binary** — choice-architecture middle-ground elimination
- **Inevitability** — bandwagon + conformity (frames outcomes as predetermined)
- **Logic** — "because" increases compliance 34% even with meaningless reasons (Langer 1978)
- **Synergy** — LOGIC + REFRAME composition

The game decomposes each persuasive response into six fragment slots (OPENER → CONNECTOR → REFRAME → BRIDGE → ESCALATION → CLOSE), each with five tagged option choices. The player composes a response. The scoring engine rewards stacking techniques against the specific NPC's documented weaknesses, with explicit combo bonuses for synergy and unique-tactic diversity.

After each round, the post-deploy view shows exactly which techniques were deployed, which targeted the NPC's weakness, and what the underlying mechanism each technique cites. The player learns by composing, not by reading a deck.

## Why this exists

Most persuasion training is either case-study anecdotes or memorize-this-line scripts. Both teach pattern-matching without teaching mechanism. The mechanism is the durable skill — once you can see *why* a frame moves, you can compose new frames on the fly. This game is a deliberately-spaced, structurally-decomposed practice instrument for that mechanism-literacy.

## What it actually does

- **8 named scenarios** with archetype NPCs (skeptical investor, corporate gatekeeper, exhausted partner, expert critic, risk-averse client, territorial manager, visionary CEO, burned founder)
- **240 written option choices** across 6 fragment slots × 5 options × 8 scenarios
- **Mechanism-tagged options** — every option carries the technique tags the response deploys
- **Combo scoring** — stacking the NPC's weakness gives explicit bonus points (+2 single targeted, +3n for k×stack, +4 for LOGIC+REFRAME synergy, +3 for ≥3 unique tactics)
- **Three outcome tiers** — DOMINATED (≥0.7 power), PARTIAL INFLUENCE (≥0.45), RESISTED (<0.45)
- **Per-NPC reaction text** — 24 distinct concession / probing / dismissal lines mapped to outcome × NPC
- **Final-results verdict tiers** — Reality Distorted (8/8), Dominant (≥5), Calibrated (≥3), Apprentice (≥1), Resisted (0)

## What it is not

- Not a meditation app, not a content-marketing app, not a chatbot.
- No analytics, no advertising, no third-party SDKs. Runs entirely on-device. See [privacy policy](https://moranetz.github.io/reality-distortion-docs/privacy.html).
- No account system. No cloud sync. Delete the app, the data is gone with it.

## Source repo structure

```
reality-distortion-ios/
├── project.yml                  # XcodeGen project config
├── RealityDistortion.xcodeproj  # Generated, not hand-edited
├── RealityDistortion/
│   ├── RealityDistortionApp.swift   # @main + launch-arg phase nav (screenshot automation)
│   ├── ContentView.swift            # Top-level navigator
│   ├── Models.swift                 # GameState + Scenario + Fragment + DeployResult
│   ├── ScenariosData.swift          # 240 options, auto-generated from source HTML
│   ├── Theme.swift                  # Colors, fonts, RDCard, RDProgressBar, RDChip
│   ├── IntroView.swift              # Library accordion + Begin
│   ├── GameView.swift               # Main game loop
│   ├── EditorSheetView.swift        # Per-slot option picker
│   ├── ReactionView.swift           # Post-deploy reaction + analysis
│   ├── FinalResultsView.swift       # End-of-run verdict
│   ├── Info.plist
│   └── Assets.xcassets/
│       ├── AppIcon.appiconset/      # 1024×1024 violet-gradient fractured-frame mark
│       └── AccentColor.colorset/
├── ExportOptions.plist          # App Store distribution
├── fastlane/
│   ├── Appfile
│   └── Fastfile                 # beta + meta + preflight lanes
├── scripts/
│   ├── preflight_check.sh       # 15-gate pre-TestFlight check
│   └── generate_appicon.py      # Stdlib SVG → PNG icon generator
└── README.md
```

## Build

```bash
xcodegen generate
open RealityDistortion.xcodeproj
# OR sim build only:
xcodebuild -project RealityDistortion.xcodeproj -scheme RealityDistortion \
  -sdk iphonesimulator -destination 'platform=iOS Simulator,name=iPhone 17 Pro' \
  -configuration Debug build CODE_SIGNING_ALLOWED=NO
```

## Ship

```bash
# Pre-flight check first:
./scripts/preflight_check.sh
# TestFlight upload (requires ASC API key in env):
bundle exec fastlane beta
# Metadata-only push:
bundle exec fastlane meta
```

The final Submit-for-Review must be clicked in App Store Connect web UI — per Apple's API wall on `POST /v1/appStoreVersions/{id}/relationships/appStoreVersionSubmission`, the API can do 95% but not the submission button itself.

## Companion projects

- [moranetz/reality-distortion-docs](https://github.com/Moranetz/reality-distortion-docs) — public support + privacy pages (GitHub Pages)
- [moranetz/Reality-Distortion](https://github.com/Moranetz/Reality-Distortion) — source HTML/JS version this iOS app was ported from

## License

MIT.
