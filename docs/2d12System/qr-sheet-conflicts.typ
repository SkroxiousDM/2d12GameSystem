// =====================================================================
//  THE 2d12 SYSTEM, VERSION 2 — PLAYER QUICK REFERENCE: CONFLICTS
//  One A4 page, one side. Players only; core path only, setup to compromise.
//  Summarises Core Rules §§10.1–10.13. The rulebook governs.
//
//  Compile with:
//      typst compile --root . docs/2d12System/qr-sheet-conflicts.typ
//  Fonts (free, Google Fonts / OFL): EB Garamond, Source Sans 3.
// =====================================================================

#import "qr-sheet-style.typ": *

#let qr-conflicts(embedded: false) = [
// section heading; in the book it stays out of the contents (the sheet is listed once)
#let sec-h(b) = heading(level: 2, outlined: not embedded, b)
#show: qr-sheet.with(title: "Scripted Conflicts", subtitle: [Core Rules §§10.1–10.13], embedded: embedded)
#set text(size: 8.1pt)
#set par(spacing: 0.55em)

#keyline[Declare intent, set Disposition, secretly script three actions. Reveal and resolve one volley at a time.]

#table(columns: (14%, 20%, 18%, 16%, 10%, 22%),
  table.header([Type], [Disposition skill], [Attack], [Defend], [Feint], [Maneuver]),
  [Fight], [Fight or Brawl], [Fight / Brawl / Shoot], [Athletics / Endure], [Deceive], [Notice / Stealth],
  [Chase], [Athletics or Drive/Pilot], [Athletics / Drive], [Athletics / Drive], [Stealth], [Notice / Survival],
  [Argument], [Persuade], [Persuade], [Will], [Deceive], [Empathy],
  [Negotiation], [Persuade], [Persuade], [Empathy], [Deceive], [Investigate],
  [Infiltration], [Stealth], [Stealth / Tech], [Deceive], [Craft], [Investigate],
  [Battle], [Lore (tactics)], [Fight], [Endure], [Deceive], [Lore],
  [Spirit Duel], [Arcana], [Arcana], [Will], [Deceive], [Lore],
  [Hack / Netwar], [Tech], [Tech], [Tech], [Deceive], [Investigate],
  [Survive the Wild], [Survival], [Survival], [Endure], [---], [Notice],
)


#grid(columns: (1fr, 1fr), column-gutter: 6mm, [

#sec-h[Setup]
Use a conflict only when the outcome matters, an opponent actively resists, and several tactical choices could change the ending. Each side states what it wants to accomplish, not only what it wants to prevent.
+ *Intent and stakes.* Each side states what winning gains and what losing allows. Establish capture, death, permanent injury or other lasting stakes now, and what conceding could look like.
+ *Type.* Choose the conflict type (table above). Use the listed skill that fits your approach; a dash means the action is unavailable.
+ *Sides.* Name the participants. A *backer* explains a meaningful contribution and commits to the side's stakes before the setup roll. Backing is free and isn't Help.
+ *Starting Disposition.* The leader rolls 2d12 + Disposition skill + highest Edge in that skill's pool, divides by 3 and rounds down. Add +1 per backer and any flat modifiers. Minimum 1.
+ *Superiority.* Each side gains 1 per category it earned: Know Thy Foe, Know Thy Battlefield, Know Thy Players (max 3). Reduce the opposing total by it, to a minimum of 0. One side at 0: the other wins at no cost. Both at 0: mutual defeat.
+ *Record* the adjusted start. It stays fixed as the recovery cap and the compromise reference.

#sec-h[Script and reveal]
Each side secretly scripts *three actions in order* and assigns an eligible participant to each. Both sides commit, then reveal the first volley together and resolve it. Repeat for volleys two and three, then script a new exchange if the conflict continues.
- *Rotation* carries across exchanges: every available participant acts once per round, and nobody acts in two volleys in a row unless they're the only one available. Helping isn't a turn.
- *Change a script:* before a volley is revealed, spend 2 Weal to replace one unrevealed action. Keep its assigned actor.

#sec-h[Action interactions]
#table(columns: (20%, 20%, 20%, 20%, 20%),
  table.header([Your action], [vs. Attack], [vs. Defend], [vs. Feint], [vs. Maneuver]),
  [Attack], [Independent], [Versus], [Trumps], [Versus],
  [Defend], [Versus], [Independent], [Trumped], [Versus],
  [Feint], [Trumped], [Trumps], [Versus], [Versus],
  [Maneuver], [Versus], [Versus], [Versus], [Independent],
)
*Trumps:* your action rolls as an independent test; the other is trumped. Feint beats Defend and loses to Attack. Two Attacks, two Defends or two Maneuvers are independent; every other pair is versus.

- *Independent:* roll against Standard 15, adjusted by explicit modifiers such as Guard. Classify each action separately. Finish both before checking defeat.
- *Versus:* both roll; the higher total wins and generates Tag Power + 1, +1 per full 3 points of margin. The loser generates no Power. Winning prevents the opposing action's normal effect.
- *Exact tie:* neither side generates Power or produces its normal effect. Paid costs stay spent.
- *Trumped:* no roll, no Power, no normal effect. Paid costs stay spent; no replacement action.

#sec-h[What conflicts change]
- *Three layers.* Disposition is the side's ability to keep pursuing its objective; Pools fuel Effort, abilities and Resistance; statuses are what happened to a character. Ordinary Attack and Feint remove Disposition only, and armour and Resistance don't reduce that loss.
- Failing, losing, tying or being trumped generates no automatic Woe, automatic injury or extra Disposition loss.
- A complication from your roll, even a Critical Failure, can't add Disposition loss or a harmful status, change the script or cancel an independent action.

], [

#sec-h[Spend Power]
All of an action's Power is one budget. Before mitigating a complication, fund at least one permitted Effect.
#table(columns: (25%, 20%, 55%),
  table.header([Action / purchase], [Power], [Result]),
  [Attack or Feint], [Commit 1 or more], [Remove opposing Disposition equal to Power committed + 1. The +1 applies once per action.],
  [Defend], [1 per point], [Restore your side's Disposition, up to its starting value.],
  [Maneuver: Impede], [1], [The opposing side's next acting participant takes −3 on their action roll.],
  [Maneuver: Gain Position], [1], [Your side's next acting participant gains one bonus die.],
  [Maneuver: Disarm], [3], [Disable a named weapon, asset or key tag for the conflict.],
  [Maneuver: Create], [2; 2 per rating], [A scene Truth, or a Situational Condition.],
)
Buy Impede, Gain Position and Disarm at most once each per Maneuver. Impede and Gain Position apply to the next scripted action, even in the next exchange, and expire unused if it makes no roll. Only one Gain Position can be pending per side (Playtest Value); its die counts toward the +2 cap.

#table(columns: (24%, 36%, 40%),
  table.header([Supplementary], [Permitted on], [Power]),
  [Enhance], [Defend or Maneuver], [Normal tier price.],
  [Restore], [Defend], [Normal tier price.],
  [Discover], [Any successful action], [1 per question.],
  [Advance], [Attack or Maneuver], [1 per segment of a separate clock.],
  [Disrupt], [Maneuver], [3; once per Maneuver.],
  [Extra Feat], [Any successful action], [1; once per action.],
  [Weaken], [Explicit ability only], [As the ability states.],
)

#sec-h[Accept injury]
Once per character per conflict, before loss is applied, accept a lasting injury to cancel some loss from a successful Attack or Feint. One participant per Attack or Feint.
#table(columns: (34%, 22%, 22%, 22%),
  table.header([Accepted injury], [Tier 2], [Tier 3], [Tier 4]),
  [Loss cancelled], [1], [2], [3],
)
The injury must follow from the action, be new or worsen a status, and stay below tier 6. It's a protected payment: it can't be Resisted or reduced.

#sec-h[Defeat and compromise]
A side loses at 0 Disposition, or when none of its participants can keep pursuing its objective. The winner achieves its intent within the stakes. Defeat doesn't automatically inflict injury. If both sides fall in the same volley, it's mutual defeat: resolve compatible parts of both intents and a shared setback.

Compare the winner's remaining Disposition with its recorded start, without rounding:
#table(columns: (58%, 42%),
  table.header([Starting Disposition lost], [Compromise]),
  [None], [None],
  [More than 0, less than half], [Minor: limited concession, delay or obligation],
  [At least half, less than three-quarters], [Significant: substantial loss or serious injury],
  [Three-quarters or more], [Major: narrow victory at a major price],
)
*Concede* before the next roll: state what the opponent gains, what your side keeps, every cost, and how the struggle ends. If accepted, apply the terms without another roll; agreed costs are protected payments. If rejected, continue.

])

#pointer[Not on this sheet: lethal stakes and continuing a conflict (Core Rules §10.2), scenery Maneuvers (§10.8), companions and reinforcements (§10.9), gear qualities (§10.10), finishing procedures (§10.12), area effects (§10.17).]
]

#qr-conflicts()
