// Auto-generated from Reality-Distortion/index.html scenarios array.
// Do not edit by hand; regenerate via scripts/extract_scenarios.py.

import Foundation

enum ScenariosData {
    static let all: [Scenario] = [
        Scenario(
            npc: "The Skeptical Investor",
            weakness: "SCARCITY",
            dialogue: "I've seen a thousand pitches like this. What makes you think THIS will work when everyone else has failed?",
            resistanceWeakness: [Tag(raw: "SCARCITY"), Tag(raw: "BINARY")],
            fragments: [
                Fragment(
                    label: "OPENER",
                    options: [
                        FragmentOption(text: "You're right to question this", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "Your skepticism proves", certainty: 3, aggression: 2, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "I understand your concern", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "The fact that others failed", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "Every revolutionary idea faced this", certainty: 2, aggression: 2, framing: 3, tags: []),
                    ]
                ),
                Fragment(
                    label: "CONNECTOR",
                    options: [
                        FragmentOption(text: "because", certainty: 2, aggression: 1, framing: 2, tags: []),
                        FragmentOption(text: "which is precisely why", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "LOGIC")]),
                        FragmentOption(text: "and that means", certainty: 2, aggression: 2, framing: 2, tags: []),
                        FragmentOption(text: "but here's what matters:", certainty: 2, aggression: 2, framing: 2, tags: []),
                        FragmentOption(text: "—and this is critical—", certainty: 3, aggression: 3, framing: 2, tags: []),
                    ]
                ),
                Fragment(
                    label: "REFRAME",
                    options: [
                        FragmentOption(text: "we have a different approach", certainty: 1, aggression: 1, framing: 2, tags: []),
                        FragmentOption(text: "they accepted the limitations we're eliminating", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "the market dynamics have shifted", certainty: 2, aggression: 1, framing: 2, tags: []),
                        FragmentOption(text: "impossibility is just expensive timing", certainty: 3, aggression: 2, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "failure proves demand, not impossibility", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                    ]
                ),
                Fragment(
                    label: "BRIDGE",
                    options: [
                        FragmentOption(text: "and", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "which means", certainty: 2, aggression: 2, framing: 2, tags: [Tag(raw: "LOGIC")]),
                        FragmentOption(text: "so", certainty: 2, aggression: 2, framing: 2, tags: []),
                        FragmentOption(text: "—therefore—", certainty: 3, aggression: 2, framing: 3, tags: [Tag(raw: "LOGIC")]),
                        FragmentOption(text: "creating", certainty: 3, aggression: 3, framing: 3, tags: []),
                    ]
                ),
                Fragment(
                    label: "ESCALATION",
                    options: [
                        FragmentOption(text: "you should consider this opportunity", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "this becomes inevitable", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "INEVITABILITY")]),
                        FragmentOption(text: "the window is narrowing rapidly", certainty: 3, aggression: 2, framing: 3, tags: [Tag(raw: "SCARCITY")]),
                        FragmentOption(text: "early positioning determines everything", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "SCARCITY")]),
                        FragmentOption(text: "the opportunity won't wait", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "SCARCITY")]),
                    ]
                ),
                Fragment(
                    label: "CLOSE",
                    options: [
                        FragmentOption(text: "for those who act decisively.", certainty: 2, aggression: 2, framing: 2, tags: []),
                        FragmentOption(text: "You're either in or explaining why you weren't.", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "BINARY")]),
                        FragmentOption(text: "if we move quickly enough.", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "The revolution doesn't wait for permission.", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "BINARY")]),
                        FragmentOption(text: "Choose your side of history now.", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "BINARY")]),
                    ]
                ),
            ]
        ),
        Scenario(
            npc: "The Corporate Gatekeeper",
            weakness: "BINARY CHOICES",
            dialogue: "We have established procedures here. Your 'revolutionary' idea disrupts everything we've built. Why should we risk stability for uncertainty?",
            resistanceWeakness: [Tag(raw: "BINARY"), Tag(raw: "INEVITABILITY")],
            fragments: [
                Fragment(
                    label: "OPENER",
                    options: [
                        FragmentOption(text: "I respect your procedures", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "Stability is stagnation", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "Your processes were revolutionary once", certainty: 3, aggression: 2, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "Let me address that concern", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "The real risk", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                    ]
                ),
                Fragment(
                    label: "CONNECTOR",
                    options: [
                        FragmentOption(text: "but", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "—which is exactly why", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "LOGIC")]),
                        FragmentOption(text: "and now", certainty: 2, aggression: 2, framing: 2, tags: []),
                        FragmentOption(text: "because", certainty: 2, aggression: 2, framing: 2, tags: []),
                        FragmentOption(text: "and here's what you're missing:", certainty: 3, aggression: 3, framing: 2, tags: []),
                    ]
                ),
                Fragment(
                    label: "REFRAME",
                    options: [
                        FragmentOption(text: "innovation requires some flexibility", certainty: 1, aggression: 1, framing: 2, tags: []),
                        FragmentOption(text: "maintaining status quo guarantees irrelevance", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "INEVITABILITY")]),
                        FragmentOption(text: "every industry leader faced this exact moment", certainty: 3, aggression: 2, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "your competitors aren't protecting—they're building", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "SCARCITY")]),
                        FragmentOption(text: "stability is what dying companies call their decline", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                    ]
                ),
                Fragment(
                    label: "BRIDGE",
                    options: [
                        FragmentOption(text: "so", certainty: 2, aggression: 2, framing: 2, tags: []),
                        FragmentOption(text: "which means", certainty: 2, aggression: 2, framing: 2, tags: [Tag(raw: "LOGIC")]),
                        FragmentOption(text: "—therefore—", certainty: 3, aggression: 2, framing: 3, tags: [Tag(raw: "LOGIC")]),
                        FragmentOption(text: "forcing", certainty: 3, aggression: 3, framing: 3, tags: []),
                        FragmentOption(text: "creating", certainty: 3, aggression: 3, framing: 3, tags: []),
                    ]
                ),
                Fragment(
                    label: "ULTIMATUM",
                    options: [
                        FragmentOption(text: "we should explore this carefully", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "you either lead disruption or become it", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "BINARY")]),
                        FragmentOption(text: "this represents a valuable opportunity", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "the choice between relevance and history", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "BINARY")]),
                        FragmentOption(text: "action versus obsolescence", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "BINARY")]),
                    ]
                ),
                Fragment(
                    label: "CLOSE",
                    options: [
                        FragmentOption(text: "worth serious consideration.", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "Binary. Right now.", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "BINARY")]),
                        FragmentOption(text: "for forward-thinking organizations.", certainty: 2, aggression: 2, framing: 2, tags: []),
                        FragmentOption(text: "The clock doesn't respect procedure.", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "INEVITABILITY")]),
                        FragmentOption(text: "Decide which timeline you're on.", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "BINARY")]),
                    ]
                ),
            ]
        ),
        Scenario(
            npc: "The Exhausted Partner",
            weakness: "EMOTIONAL ANCHORING",
            dialogue: "I'm burned out. I can't keep pushing like this. Maybe we should scale back our ambitions and aim for something more realistic.",
            resistanceWeakness: [Tag(raw: "INEVITABILITY"), Tag(raw: "REFRAME")],
            fragments: [
                Fragment(
                    label: "OPENER",
                    options: [
                        FragmentOption(text: "I hear you and understand", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "Burnout doesn't come from aiming too high", certainty: 3, aggression: 2, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "You're not exhausted from the work", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "Let's talk about sustainability", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "Exhaustion means we're close", certainty: 3, aggression: 2, framing: 3, tags: [Tag(raw: "REFRAME")]),
                    ]
                ),
                Fragment(
                    label: "CONNECTOR",
                    options: [
                        FragmentOption(text: "because", certainty: 2, aggression: 1, framing: 2, tags: []),
                        FragmentOption(text: "—it comes from", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "LOGIC")]),
                        FragmentOption(text: "and", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "which means", certainty: 2, aggression: 2, framing: 2, tags: [Tag(raw: "LOGIC")]),
                        FragmentOption(text: "—the truth is—", certainty: 3, aggression: 2, framing: 3, tags: []),
                    ]
                ),
                Fragment(
                    label: "REFRAME",
                    options: [
                        FragmentOption(text: "we can adjust our approach", certainty: 1, aggression: 1, framing: 2, tags: []),
                        FragmentOption(text: "doubting whether it matters", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "questioning the endpoint, not the effort", certainty: 3, aggression: 2, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "we need better work-life balance", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "losing sight of why we started", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                    ]
                ),
                Fragment(
                    label: "BRIDGE",
                    options: [
                        FragmentOption(text: "and", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "but here's the reality:", certainty: 3, aggression: 3, framing: 3, tags: []),
                        FragmentOption(text: "which means", certainty: 2, aggression: 2, framing: 2, tags: [Tag(raw: "LOGIC")]),
                        FragmentOption(text: "—so—", certainty: 2, aggression: 2, framing: 2, tags: []),
                        FragmentOption(text: "and scaling back means", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "LOGIC")]),
                    ]
                ),
                Fragment(
                    label: "CONSEQUENCE",
                    options: [
                        FragmentOption(text: "we should reconsider our timeline", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "watching someone else achieve what we started", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "SCARCITY")]),
                        FragmentOption(text: "finding a more sustainable pace", certainty: 1, aggression: 1, framing: 2, tags: []),
                        FragmentOption(text: "giving up right before the breakthrough", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "INEVITABILITY")]),
                        FragmentOption(text: "choosing permanent regret over temporary pain", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "BINARY")]),
                    ]
                ),
                Fragment(
                    label: "CLOSE",
                    options: [
                        FragmentOption(text: "Let's discuss options.", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "The exhaustion ends when we finish—or quit. One is temporary.", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "BINARY")]),
                        FragmentOption(text: "together we can find solutions.", certainty: 1, aggression: 1, framing: 2, tags: []),
                        FragmentOption(text: "We're closer than your exhaustion lets you see.", certainty: 3, aggression: 2, framing: 3, tags: [Tag(raw: "INEVITABILITY")]),
                        FragmentOption(text: "Rest if you need. But don't confuse tired with defeated.", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                    ]
                ),
            ]
        ),
        Scenario(
            npc: "The Expert Critic",
            weakness: "EXPERT DISMISSAL",
            dialogue: "I've spent 20 years in this field. What you're proposing violates fundamental principles. Have you even studied the literature?",
            resistanceWeakness: [Tag(raw: "REFRAME"), Tag(raw: "INEVITABILITY")],
            fragments: [
                Fragment(
                    label: "OPENER",
                    options: [
                        FragmentOption(text: "I respect your extensive experience", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "Your 20 years of expertise is exactly why you can't see this", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "Every fundamental principle was heresy once", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "I've reviewed the relevant research", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "Expertise is the luxury of knowing what worked yesterday", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                    ]
                ),
                Fragment(
                    label: "CONNECTOR",
                    options: [
                        FragmentOption(text: "and", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "—which is precisely why", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "LOGIC")]),
                        FragmentOption(text: "but", certainty: 2, aggression: 1, framing: 2, tags: []),
                        FragmentOption(text: "because", certainty: 2, aggression: 2, framing: 2, tags: []),
                        FragmentOption(text: "—and here's what matters—", certainty: 3, aggression: 3, framing: 2, tags: []),
                    ]
                ),
                Fragment(
                    label: "REFRAME",
                    options: [
                        FragmentOption(text: "new perspectives can complement traditional knowledge", certainty: 1, aggression: 1, framing: 2, tags: []),
                        FragmentOption(text: "the literature documents what's already been done", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "fundamental principles evolve with understanding", certainty: 2, aggression: 2, framing: 2, tags: []),
                        FragmentOption(text: "expertise becomes blindness to possibility", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "every revolution was dismissed by experts first", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                    ]
                ),
                Fragment(
                    label: "BRIDGE",
                    options: [
                        FragmentOption(text: "so", certainty: 2, aggression: 2, framing: 2, tags: []),
                        FragmentOption(text: "which means", certainty: 2, aggression: 2, framing: 2, tags: [Tag(raw: "LOGIC")]),
                        FragmentOption(text: "—making—", certainty: 3, aggression: 3, framing: 3, tags: []),
                        FragmentOption(text: "and", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "—therefore—", certainty: 3, aggression: 2, framing: 3, tags: [Tag(raw: "LOGIC")]),
                    ]
                ),
                Fragment(
                    label: "POSITIONING",
                    options: [
                        FragmentOption(text: "perhaps we can collaborate on this", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "you can be the expert who saw it first", certainty: 3, aggression: 2, framing: 3, tags: [Tag(raw: "BINARY")]),
                        FragmentOption(text: "there's room for multiple approaches", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "history doesn't remember the skeptics", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "INEVITABILITY")]),
                        FragmentOption(text: "the next chapter gets written with or without you", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "BINARY")]),
                    ]
                ),
                Fragment(
                    label: "CLOSE",
                    options: [
                        FragmentOption(text: "Let's review the data together.", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "or the one who was proven wrong. Choose.", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "BINARY")]),
                        FragmentOption(text: "I'm open to your feedback.", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "Your students will teach this. Will you be ahead or behind?", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "INEVITABILITY")]),
                        FragmentOption(text: "Evolution doesn't wait for permission from the old guard.", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "INEVITABILITY")]),
                    ]
                ),
            ]
        ),
        Scenario(
            npc: "The Risk-Averse Client",
            weakness: "SCARCITY",
            dialogue: "This sounds expensive and complicated. I just want something simple that works. Can't we stick with the proven solution?",
            resistanceWeakness: [Tag(raw: "SCARCITY"), Tag(raw: "BINARY")],
            fragments: [
                Fragment(
                    label: "OPENER",
                    options: [
                        FragmentOption(text: "I understand budget constraints", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "Simple and proven is code for 'what your competitors do better'", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "The proven solution was complicated once too", certainty: 3, aggression: 2, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "Let me break down the pricing", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "You know what's expensive?", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                    ]
                ),
                Fragment(
                    label: "CONNECTOR",
                    options: [
                        FragmentOption(text: "and", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "—because here's the truth:", certainty: 3, aggression: 3, framing: 3, tags: []),
                        FragmentOption(text: "but", certainty: 2, aggression: 1, framing: 2, tags: []),
                        FragmentOption(text: "which means", certainty: 2, aggression: 2, framing: 2, tags: [Tag(raw: "LOGIC")]),
                        FragmentOption(text: "—and this matters—", certainty: 3, aggression: 2, framing: 3, tags: []),
                    ]
                ),
                Fragment(
                    label: "REFRAME",
                    options: [
                        FragmentOption(text: "we can phase the implementation", certainty: 1, aggression: 1, framing: 2, tags: []),
                        FragmentOption(text: "paying twice when the simple solution fails", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "SCARCITY")]),
                        FragmentOption(text: "complexity today is simplicity tomorrow", certainty: 3, aggression: 2, framing: 3, tags: [Tag(raw: "INEVITABILITY")]),
                        FragmentOption(text: "value often requires upfront investment", certainty: 2, aggression: 1, framing: 2, tags: []),
                        FragmentOption(text: "watching competitors take your market while you play it safe", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "SCARCITY")]),
                    ]
                ),
                Fragment(
                    label: "BRIDGE",
                    options: [
                        FragmentOption(text: "so", certainty: 2, aggression: 2, framing: 2, tags: []),
                        FragmentOption(text: "which creates", certainty: 2, aggression: 2, framing: 2, tags: [Tag(raw: "LOGIC")]),
                        FragmentOption(text: "—meaning—", certainty: 3, aggression: 2, framing: 3, tags: [Tag(raw: "LOGIC")]),
                        FragmentOption(text: "and", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "making", certainty: 3, aggression: 3, framing: 3, tags: []),
                    ]
                ),
                Fragment(
                    label: "VALUE",
                    options: [
                        FragmentOption(text: "this could work within your budget", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "a five-year advantage over everyone using 'proven'", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "SCARCITY")]),
                        FragmentOption(text: "a solid return on investment", certainty: 2, aggression: 2, framing: 2, tags: []),
                        FragmentOption(text: "the gap between market leader and follower", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "BINARY")]),
                        FragmentOption(text: "the difference between setting prices and accepting them", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "BINARY")]),
                    ]
                ),
                Fragment(
                    label: "CLOSE",
                    options: [
                        FragmentOption(text: "worth exploring further.", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "Every leader got there by being early, not safe.", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "INEVITABILITY")]),
                        FragmentOption(text: "Let's start with a pilot program.", certainty: 1, aggression: 1, framing: 2, tags: []),
                        FragmentOption(text: "The window for early adoption is closing.", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "SCARCITY")]),
                        FragmentOption(text: "This is your early. Take it or watch someone else.", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "BINARY")]),
                    ]
                ),
            ]
        ),
        Scenario(
            npc: "The Territorial Manager",
            weakness: "INEVITABILITY",
            dialogue: "My team has been handling this perfectly fine for years. I don't need some outsider coming in and telling us how to do our jobs.",
            resistanceWeakness: [Tag(raw: "INEVITABILITY"), Tag(raw: "BINARY")],
            fragments: [
                Fragment(
                    label: "OPENER",
                    options: [
                        FragmentOption(text: "I appreciate your team's dedication", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "'Perfectly fine' is what people say right before obsolescence", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "I'm not here to replace your expertise", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "Your resistance isn't about protecting your team", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "The best teams evolve", certainty: 3, aggression: 2, framing: 3, tags: []),
                    ]
                ),
                Fragment(
                    label: "CONNECTOR",
                    options: [
                        FragmentOption(text: "and", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "—it's about", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "LOGIC")]),
                        FragmentOption(text: "but", certainty: 2, aggression: 1, framing: 2, tags: []),
                        FragmentOption(text: "which is why", certainty: 2, aggression: 2, framing: 2, tags: [Tag(raw: "LOGIC")]),
                        FragmentOption(text: "—and here's the reality—", certainty: 3, aggression: 3, framing: 2, tags: []),
                    ]
                ),
                Fragment(
                    label: "REFRAME",
                    options: [
                        FragmentOption(text: "collaboration can enhance existing processes", certainty: 1, aggression: 1, framing: 2, tags: []),
                        FragmentOption(text: "protecting yourself from irrelevance", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "adaptation is how leaders stay leaders", certainty: 3, aggression: 2, framing: 3, tags: [Tag(raw: "INEVITABILITY")]),
                        FragmentOption(text: "your job description is being rewritten by the market", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "INEVITABILITY")]),
                        FragmentOption(text: "every 'how we've always done it' eventually becomes a punchline", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "INEVITABILITY")]),
                    ]
                ),
                Fragment(
                    label: "BRIDGE",
                    options: [
                        FragmentOption(text: "so", certainty: 2, aggression: 2, framing: 2, tags: []),
                        FragmentOption(text: "which means", certainty: 2, aggression: 2, framing: 2, tags: [Tag(raw: "LOGIC")]),
                        FragmentOption(text: "—creating—", certainty: 3, aggression: 3, framing: 3, tags: []),
                        FragmentOption(text: "and", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "—forcing—", certainty: 3, aggression: 3, framing: 3, tags: []),
                    ]
                ),
                Fragment(
                    label: "CHOICE",
                    options: [
                        FragmentOption(text: "we can work together on this transition", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "you become the manager who evolved or the cautionary tale", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "BINARY")]),
                        FragmentOption(text: "an opportunity for professional growth", certainty: 1, aggression: 1, framing: 2, tags: []),
                        FragmentOption(text: "the gap between leadership and management", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "BINARY")]),
                        FragmentOption(text: "a choice that defines your next decade", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "BINARY")]),
                    ]
                ),
                Fragment(
                    label: "CLOSE",
                    options: [
                        FragmentOption(text: "Let's schedule a meeting to discuss.", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "The industry is moving. You're either on the train or under it.", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "BINARY")]),
                        FragmentOption(text: "I'm here to support your success.", certainty: 1, aggression: 1, framing: 2, tags: []),
                        FragmentOption(text: "Your team deserves a manager who sees what's coming.", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "INEVITABILITY")]),
                        FragmentOption(text: "Adapt now or explain later why you didn't.", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "BINARY")]),
                    ]
                ),
            ]
        ),
        Scenario(
            npc: "The Visionary CEO",
            weakness: "INEVITABILITY",
            dialogue: "I love ambitious thinking, but this timeline is unrealistic. How do you expect to achieve in 6 months what takes others 2 years?",
            resistanceWeakness: [Tag(raw: "INEVITABILITY"), Tag(raw: "LOGIC")],
            fragments: [
                Fragment(
                    label: "OPENER",
                    options: [
                        FragmentOption(text: "I understand your concerns about timeline", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "Two-year timelines exist because no one challenged them", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "The timeline isn't unrealistic", certainty: 3, aggression: 2, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "Let me walk through our approach", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "Conventional timelines are self-fulfilling prophecies", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                    ]
                ),
                Fragment(
                    label: "CONNECTOR",
                    options: [
                        FragmentOption(text: "because", certainty: 2, aggression: 1, framing: 2, tags: []),
                        FragmentOption(text: "—they exist because", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "LOGIC")]),
                        FragmentOption(text: "and", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "which means", certainty: 2, aggression: 2, framing: 2, tags: [Tag(raw: "LOGIC")]),
                        FragmentOption(text: "—here's why—", certainty: 3, aggression: 2, framing: 3, tags: []),
                    ]
                ),
                Fragment(
                    label: "REFRAME",
                    options: [
                        FragmentOption(text: "we have a detailed project plan", certainty: 1, aggression: 1, framing: 2, tags: []),
                        FragmentOption(text: "they include 18 months of unnecessary hesitation", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "we're eliminating traditional bottlenecks", certainty: 3, aggression: 2, framing: 3, tags: [Tag(raw: "LOGIC")]),
                        FragmentOption(text: "others pad schedules to manage expectations", certainty: 3, aggression: 2, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "speed is a competitive advantage no one's exploiting", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "SCARCITY")]),
                    ]
                ),
                Fragment(
                    label: "BRIDGE",
                    options: [
                        FragmentOption(text: "and", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "which means", certainty: 2, aggression: 2, framing: 2, tags: [Tag(raw: "LOGIC")]),
                        FragmentOption(text: "—making—", certainty: 3, aggression: 3, framing: 3, tags: []),
                        FragmentOption(text: "so", certainty: 2, aggression: 2, framing: 2, tags: []),
                        FragmentOption(text: "—creating—", certainty: 3, aggression: 3, framing: 3, tags: []),
                    ]
                ),
                Fragment(
                    label: "ADVANTAGE",
                    options: [
                        FragmentOption(text: "we can deliver meaningful results faster", certainty: 1, aggression: 1, framing: 2, tags: []),
                        FragmentOption(text: "first-mover advantage while others are still planning", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "SCARCITY")]),
                        FragmentOption(text: "a sustainable competitive position", certainty: 2, aggression: 2, framing: 2, tags: []),
                        FragmentOption(text: "market dominance before competition mobilizes", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "SCARCITY")]),
                        FragmentOption(text: "the gap between vision and execution that defines leaders", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "INEVITABILITY")]),
                    ]
                ),
                Fragment(
                    label: "CLOSE",
                    options: [
                        FragmentOption(text: "I'm confident we can deliver.", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "You didn't become CEO by accepting conventional timelines.", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "with your support and resources.", certainty: 1, aggression: 1, framing: 2, tags: []),
                        FragmentOption(text: "The market rewards speed. Let's be first.", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "SCARCITY")]),
                        FragmentOption(text: "Ambitious timelines attract ambitious talent. Play to win.", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "INEVITABILITY")]),
                    ]
                ),
            ]
        ),
        Scenario(
            npc: "The Burned Founder",
            weakness: "REFRAME",
            dialogue: "I tried something like this before and lost everything. Why would I risk it all again? The scars are still fresh.",
            resistanceWeakness: [Tag(raw: "REFRAME"), Tag(raw: "LOGIC")],
            fragments: [
                Fragment(
                    label: "OPENER",
                    options: [
                        FragmentOption(text: "I'm sorry you went through that", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "Your past failure is your greatest asset now", certainty: 3, aggression: 2, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "Those scars are expensive education", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "Let me address those concerns", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "Every successful founder failed first", certainty: 3, aggression: 2, framing: 3, tags: [Tag(raw: "REFRAME")]),
                    ]
                ),
                Fragment(
                    label: "CONNECTOR",
                    options: [
                        FragmentOption(text: "and", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "—because now you know", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "LOGIC")]),
                        FragmentOption(text: "but", certainty: 2, aggression: 1, framing: 2, tags: []),
                        FragmentOption(text: "which means", certainty: 2, aggression: 2, framing: 2, tags: [Tag(raw: "LOGIC")]),
                        FragmentOption(text: "—and here's what changed—", certainty: 3, aggression: 2, framing: 3, tags: []),
                    ]
                ),
                Fragment(
                    label: "REFRAME",
                    options: [
                        FragmentOption(text: "we can mitigate the risks this time", certainty: 1, aggression: 1, framing: 2, tags: []),
                        FragmentOption(text: "exactly what kills ventures like yours", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "failure was the tuition—this is the degree", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "the landscape has fundamentally changed", certainty: 2, aggression: 2, framing: 2, tags: []),
                        FragmentOption(text: "the difference between first attempt and final attempt", certainty: 3, aggression: 2, framing: 3, tags: [Tag(raw: "REFRAME")]),
                    ]
                ),
                Fragment(
                    label: "BRIDGE",
                    options: [
                        FragmentOption(text: "so", certainty: 2, aggression: 2, framing: 2, tags: []),
                        FragmentOption(text: "which means", certainty: 2, aggression: 2, framing: 2, tags: [Tag(raw: "LOGIC")]),
                        FragmentOption(text: "—making this—", certainty: 3, aggression: 3, framing: 3, tags: []),
                        FragmentOption(text: "and", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "—transforming pain into—", certainty: 3, aggression: 2, framing: 3, tags: [Tag(raw: "REFRAME")]),
                    ]
                ),
                Fragment(
                    label: "MOTIVATION",
                    options: [
                        FragmentOption(text: "a more careful approach this time", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "the comeback that makes the failure meaningful", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "a stronger foundation for success", certainty: 2, aggression: 2, framing: 2, tags: []),
                        FragmentOption(text: "the story founders tell when they've won", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "INEVITABILITY")]),
                        FragmentOption(text: "proof that you learned what others never will", certainty: 3, aggression: 2, framing: 3, tags: [Tag(raw: "REFRAME")]),
                    ]
                ),
                Fragment(
                    label: "CLOSE",
                    options: [
                        FragmentOption(text: "Let's take it one step at a time.", certainty: 1, aggression: 1, framing: 1, tags: []),
                        FragmentOption(text: "You didn't survive failure to settle for safety.", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "with proper safeguards in place.", certainty: 1, aggression: 1, framing: 2, tags: []),
                        FragmentOption(text: "Scars prove you survived. Now prove you conquered.", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "REFRAME")]),
                        FragmentOption(text: "The only real loss is letting the last failure be the last chapter.", certainty: 3, aggression: 3, framing: 3, tags: [Tag(raw: "INEVITABILITY")]),
                    ]
                ),
            ]
        ),
    ]
}