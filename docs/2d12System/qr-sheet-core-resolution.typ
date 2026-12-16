// =====================================================================
//  THE 2d12 SYSTEM, VERSION 2 — PLAYER QUICK REFERENCE: CORE RESOLUTION
//  One A4 page, one side. Players only; core path only.
//  Summarises Core Rules §§2–2.6, §5, §6 and §9.1. The rulebook governs.
//
//  Compile with:
//      typst compile --root . docs/2d12System/qr-sheet-core-resolution.typ
//  Fonts (free, Google Fonts / OFL): EB Garamond, Source Sans 3.
// =====================================================================

#import "qr-sheet-style.typ": *

#let qr-core-resolution(embedded: false) = [
// section heading; in the book it stays out of the contents (the sheet is listed once)
#let sec-h(b) = heading(level: 2, outlined: not embedded, b)
#show: qr-sheet.with(title: "The Core Resolution Roll", subtitle: [Core Rules §§2–2.6], embedded: embedded)

#keyline[Roll 2d12 + Skill + Modifiers vs. Difficulty. Meet or exceed it to succeed.]

#grid(columns: (1fr, 1fr), column-gutter: 6mm, [

#sec-h[Action sequence]
+ *Goal and approach.* Say what you want to accomplish and how. Agree what accomplishing it takes (the Truth, tier, rating or clock segments needed) and what a smaller result achieves. Don't change this after the roll.
+ *Difficulty and danger.* Confirm you can attempt it. The GM sets the Difficulty and names the danger: what could go wrong. Unavoidable costs are stated separately.
+ *Before the roll.* Declare and pay for bonus dice.
+ *Roll.* Designate one d12 as the Complication die. Retain it and the highest single other action die; discard the rest.
+ *Outcome and Power.* Compare the total with the Difficulty, read the outcome and generate Power.
+ *Complications.* The GM states each complication's consequence and severity. For each, choose whether to buy it off with Woe.
+ *Buy the result.* Spend Power on Effects. Keep enough for the Effect agreed in step 1.
+ *Mitigate and Resist.* For each complication not bought off, spend surplus Power to mitigate it, then Resist what remains once.
+ *Record.* Note progress, lasting facts and resource changes.

*Success isn't the goal.* Success lets you buy Effects; the Effects you buy are what the action accomplishes. If they meet the agreed requirement, the goal is achieved. If not, record the progress they make.

#sec-h[Modifiers]
#table(columns: (31%, 69%),
  table.header([Source], [Apply]),
  [Skill], [+0 to +4; untrained +0.],
  [Personal statuses], [Add the highest relevant helpful tier; subtract the highest relevant harmful tier.],
  [Situational Conditions], [Add the highest relevant helpful rating; subtract the highest relevant harmful rating.],
  [Fixed modifiers], [A rule that names one (such as Impede −3) applies it on top; it uses no slot.],
  [Truths], [Nothing to the roll. They decide whether an action is possible, certain or needs something first.],
  [Tags], [Nothing to the roll. Each relevant tag supplies +1 Power on a success, maximum +2.],
)
Use at most one helpful and one harmful modifier from each slot; equal ratings don't combine. A background, Knowledge Skill or tool grants permission to attempt, not a bonus.

#sec-h[Difficulty]
#table(columns: (1fr, auto, 1fr, auto, 1fr, auto, 1fr, auto),
  table.header([Difficulty], [Target], [Difficulty], [Target], [Difficulty], [Target], [Difficulty], [Target]),
  [Routine], [9], [Standard], [15], [Formidable], [21], [Epic], [27],
  [Easy], [12], [Hard], [18], [Heroic], [24], [Divine], [30],
)
Trivial actions don't roll; they happen. Each step is 3 points. A target pushed below 9 still needs a roll.

#sec-h[Odds of success]
Need on the dice = Difficulty − Skill − net modifiers.
#table(columns: (14%,) + (1fr,) * 8,
  table.header([Need], [7+], [9+], [11+], [13+], [15+], [17+], [19+], [21+]),
  [0 bonus], [90%], [81%], [69%], [54%], [38%], [25%], [15%], [7%],
  [+1 die], [97%], [92%], [84%], [71%], [54%], [38%], [24%], [12%],
  [+2 dice], [99%], [96%], [90%], [79%], [62%], [46%], [30%], [16%],
)

#sec-h[Spend Weal]
The party shares Weal (max 6). It comes from unspent Power and loses 1 at the end of each scene.
#table(columns: (78%, 22%),
  table.header([Spend], [Weal]),
  [Add a bonus die], [1, then 2],
  [+1 Power on a success], [2],
  [Ask the GM a question (Discover)], [1],
  [Create a Truth], [2],
  [Reduce Woe by 1], [2],
)
When the party is short, the GM may let you pay any spend except Reduce Woe by giving the GM 1 Woe per Weal.

], [

#sec-h[Bonus dice]
Maximum *+2 bonus dice* from all sources, free dice included. Retain the Complication die and the highest other action die; never pick a lower die to make a match.
#table(columns: (25%, 75%),
  table.header([Source], [Cost]),
  [Effort], [3 points from the relevant pool, minus that pool's Edge (minimum 0), per use.],
  [Weal], [1 for the first die, 2 for the second.],
  [Woe], [Give the GM 1 Woe for the first die, 2 for the second (Playtest Value).],
  [Help], [An ally spends 1 pool point and shares the consequences.],
  [Specialisation], [Free: one die when a Specialisation directly applies.],
)
*Effort.* Use it up to your Effort Level times per roll (1 at start). Each use buys +1 bonus die *before rolling*, or +1 Power *after a success*. Effort can't turn a failure into a success. Pay Effort and Help in full; paying the last point of a pool runs it dry (Core Rules §6.1).

#sec-h[Outcomes]
Compare the retained faces, without Skill or modifiers.
#table(columns: (27%, 37%, 36%),
  table.header([Complication die], [Total ≥ Difficulty], [Total < Difficulty]),
  [Lower than the other], [Clean Success], [Failure with a Benefit],
  [Higher than the other], [Success with Complication], [Failure with Complication],
  [Matching], [Critical Success], [Critical Failure],
)
- *Success Power:* Tag Power (+1 per relevant tag, max +2) + 1, +1 per full 3 points above Difficulty. Critical Success adds +1 Power and a flourish, not a free Effect.
- *Failure:* no Power, including Tag Power, and no automatic Woe. A Benefit is a fictional opening the GM names, not a success. Critical Failure brings one major complication from the named danger.
- *Unspent Power* becomes Weal. It accomplishes nothing in the fiction now.

#sec-h[Spend Power on Effects]
#table(columns: (19%, 26%, 55%),
  table.header([Effect], [Cost], [Does]),
  [Attack], [1 per tier], [Inflict a harmful status (in conflicts, see that sheet).],
  [Weaken], [1 per tier; 2 per rating], [Reduce a status, reduce a harmful Condition, or Suppress a tag for the scene.],
  [Create], [2; 2 per rating], [A scene Truth or a Situational Condition. +1 to outlast the scene.],
  [Enhance], [1 per tier], [Give an ally a helpful status.],
  [Restore], [1 per tier], [Reduce a harmful status; lasting injuries have limits.],
  [Discover], [1], [Ask the GM one question; get a true, useful answer.],
  [Advance], [1 per segment], [Tick a progress clock.],
  [Disrupt], [3], [Cancel or delay an enemy's prepared action, or remove 1 Woe.],
  [Extra Feat], [1], [A second, related goal with the same action.],
)

#sec-h[Complications and responses]
#table(columns: (17%, 68%, 15%),
  table.header([Severity], [Fictional impact], [Buyoff]),
  [Minor], [Changes the next decision or creates a limited problem.], [1 Woe],
  [Moderate], [Significantly changes the scene or creates a substantial follow-up problem.], [2 Woe],
  [Major], [Dramatically escalates the situation or creates serious, lasting trouble.], [3 Woe],
)
For each complication, in order:
+ *Buy it off:* give the GM Woe at its original severity to cancel it, or decline.
+ *Mitigate:* each surplus Power reduces it one band. Reserve the agreed Effect's Power first.
+ *Resist* once: roll 2 + pool Edge d12, read the highest. Cost: 9–12 → 1, 5–8 → 2, 1–4 → 3; two or more 12s → 0 and clear a tier-1 status. It reduces a complication one band or an incoming harmful status 2 tiers. Don't subtract Edge from the cost.
+ *Resolve* what remains. A complication can't cancel or empty an Effect you bought.

])

#pointer[Not on this sheet: versus tests and automatic success (Core Rules §2.5), Risky rolls (§2.7), dice manipulation (§2.8), running dry and recovery (§6), scripted conflicts (§10 and the Conflicts sheet).]
]

#qr-core-resolution()
