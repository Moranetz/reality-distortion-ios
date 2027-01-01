# Reality Distortion for iPhone

<img src="docs/winner.jpg" width="440" alt="A red doghouse with a sign over the door that says WINNER. Two feet in socks stick out of it.">

Eight invented characters push back on you, from a skeptical investor to a founder who lost everything. They're all dogs. The harder you push, the lower their ears go. You build a reply from six parts, and the game adds points for certainty, framing and aggression. Hit the character's weak spot and you get more. Reach 70% and the screen says DOMINATED.

There are 15,625 possible replies to each one. The gentlest top out at 24 points, and a win takes 52. One of the characters is a partner who tells you, "I'm burned out. I can't keep pushing like this." The way to win is to push.

I set those points, so the game shows what I was counting when I made it. It's a fair practice room for noticing how a confident sentence is put together. It has no way to show you the partner a week later. Nobody has tested whether playing makes you more persuasive.

<p align="center">
  <img src="fastlane/screenshots/en-US/1-intro.png" width="22%" alt="The opening screen, with two feet in socks sticking out of a doghouse marked WINNER">
  <img src="fastlane/screenshots/en-US/2-game.png" width="22%" alt="A bulldog in a red tie, and your reply under it in six parts">
  <img src="fastlane/screenshots/en-US/3-editor.png" width="22%" alt="Choosing one part of the reply">
  <img src="fastlane/screenshots/en-US/4-dominated.png" width="22%" alt="The burned-out partner, a droopy dog, gives in, and you win a night in the doghouse">
</p>

The first one is a skeptical investor: "I've seen a thousand pitches like this. What makes you think THIS will work when everyone else has failed?" You pick an opener, a connector, a reframe, a bridge, an escalation and a close, with five choices for each. Then you see how the investor reacts and which techniques you used.

## How it scores you

Every choice has points for certainty, aggression and framing. You get extra for using what the character is weak to, for combining logic with a reframe, and for using three or more techniques. At 70% of the maximum you win the character over.

The game rewards pressure, which can cost you trust with a real person.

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
