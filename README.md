# Reality Distortion for iPhone

A game about framing. Eight made-up characters push back on you, and you build a six-part reply aimed at what each one gives way to.

<p align="center">
  <img src="fastlane/screenshots/en-US/1-intro.png" width="22%" alt="Intro screen">
  <img src="fastlane/screenshots/en-US/2-game.png" width="22%" alt="A character and six empty parts of a reply">
  <img src="fastlane/screenshots/en-US/3-editor.png" width="22%" alt="Choosing one part of the reply">
  <img src="fastlane/screenshots/en-US/4-dominated.png" width="22%" alt="The character's reaction and the techniques used">
</p>

The first one is a skeptical investor: "I've seen a thousand pitches like this. What makes you think THIS will work when everyone else has failed?" You pick an opener, a connector, a reframe, a bridge, an escalation and a close, with five choices for each. Then you see how the investor reacts and which techniques you used.

## How it scores you

Every choice has points for certainty, aggression and framing. You get extra for using what the character is weak to, for combining logic with a reframe, and for using three or more techniques. At 70% of the maximum you win the character over.

I wrote the characters and the scores. They're my judgment, and nobody has tested whether playing makes you more persuasive. The game rewards pressure, which can cost you trust with a real person.

In December 2026 I corrected two of the notes inside the game. One said giving any reason makes people 34% more likely to agree. In that 1978 study it only worked with an empty reason when the favor was small.

## Run it

It isn't on the App Store. You need a Mac with Xcode and [XcodeGen](https://github.com/yonaskolb/XcodeGen).

```bash
git clone https://github.com/Moranetz/reality-distortion-ios.git
cd reality-distortion-ios
xcodegen generate
open RealityDistortion.xcodeproj
```

Pick an iPhone simulator and press Run. It needs iOS 16 or later, and it doesn't use an account or a network connection.

The characters and choices are in `RealityDistortion/ScenariosData.swift`. The scoring is in `RealityDistortion/Models.swift`.
