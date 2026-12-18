#import "common.typ": *

== Module I --- The Oracle <mod-oracle>

#columns(2, gutter: 6mm)[
Use this module when a fact is unsettled and nobody at the table, GM included, has decided it: whether the ferry still runs, whether the sentry is awake, whether the stranger kept the promise. The Oracle answers one yes/no question with the core roll, and the Complication die supplies the twist.

The module adds no new dice, currencies or tables. It is not an action roll, and it grants no Power, Weal, Woe or XP.

// PLAYTEST: the whole module is a proposal. Targets, the Tychē limit and the rider rules need testing.

=== I.1 When to Ask <mod-oracle-when>
Ask only when all three are true:
- The fact is unsettled. No established Truth, resolved outcome or earlier answer already decides it.
- The answer matters to the scene or the story.
- More than one answer is plausible. Otherwise decide it: if one answer is certain, it simply happens (@core-possibility-before-difficulty).

#strong[What the Oracle can't do.]
- It never overturns an established fact, Truth or resolved outcome.
- It never replaces an action roll. A character who tries to change the world rolls the action. If an answer could hurt a character, name the danger first and resolve the action as a normal roll (@core-risky-rolls).
- It never decides what a player's character does, thinks or feels.
- It doesn't return clues. Core clues are never rolled for (Module F.1), and Discover and Spellcraft's divination still return true answers the GM holds. A rumour table gives a claim that may be wrong; the Oracle settles whether the thing is so.
- It doesn't set a faction's Qualities, Standing or clocks (Module E). It may settle an unsettled fact about what a faction did.

Any player may ask. With a GM, the GM may ask on the world's behalf, and nobody can Invoke on that roll (I.3). Without a GM, the table decides the question and its likelihood together.

=== I.2 Likelihood <mod-oracle-likelihood>
Before rolling, agree how likely a yes is, judging only from the fiction. Likelihood sets the target.

#figure(table(columns: (34%, 18%, 48%),
  table.header([Likelihood], [Target], [Chance of any yes]),
  [Very likely], [7], [89.58%],
  [Likely], [10], [75.00%],
  [Even], [13], [54.17%],
  [Unlikely], [16], [31.25%],
  [Very unlikely], [19], [14.58%],
))

Each step is 3 points, the same as the Difficulty ladder (@core-difficulty-ladder), but the targets are not ladder numbers. Even sits at 13, which leans slightly toward yes (54.17%); 14 would lean toward no by the same margin (@core-odds-reference).

Truths and Conditions add nothing to the roll. They inform the likelihood you choose. If players disagree, use the less extreme option. Likelihood can't change after the roll.

=== I.3 The Roll <mod-oracle-roll>
Roll 2d12 and designate one die as the Complication die. Add nothing: no Skill, status, Condition, tag, bonus die, Effort, Help, Weal or Woe. Compare the total with the target and classify the result under @core-outcomes.

#strong[Tychē Points.] The asking player may Invoke once per question (@core-tyche-points): reroll all the dice, or add +2 to the total after rolling. Justify it with a tag, Truth or Belief that bears on the question. The reroll replaces the original roll as a whole. The +2 changes only the total, never a die face, so it can flip a No to a Yes but can't change which side of the other die the Complication die is on (@core-dice-manipulation). Declare can't answer a question.

=== I.4 Reading the Answer <mod-oracle-reading>
#figure(table(columns: (30%, 22%, 48%),
  table.header([Core outcome], [Answer], [Meaning]),
  [Critical Success], [Yes, and], [Yes, with a fitting flourish.],
  [Clean Success], [Yes], [Plainly yes.],
  [Success with Complication], [Yes, but], [Yes, with a catch: a cost, delay or condition.],
  [Failure with a Benefit], [No, but], [No, though an opening or alternative appears.],
  [Failure with Complication], [No, and], [No, and it is worse: a further obstacle or turn.],
  [Critical Failure], [No, and], [No, with a serious turn, fitting the established fiction.],
))

The asking player proposes the "and" or "but" clause. The table agrees, and the GM rules on disagreement. Riders obey these limits:
- A rider is a fictional fact, not a complication. It has no severity and can't be bought off, mitigated or Resisted (@core-doubles).
- A rider that would hurt a character is only a hook. Harm happens when a roll, danger or other rule triggers it.
- A flourish or an opening grants no Power, Weal, Tychē Point, bonus or status, as with the matching core outcomes (@core-outcomes).
- A serious turn introduces no otherwise unestablished death, permanent injury or unrelated catastrophe.
- A rider can't contradict a Truth, cancel a purchased Effect or reverse a resolved outcome.

=== I.5 Recording and Re-asking <mod-oracle-recording>
Record an answer that matters beyond the scene as a Truth with scope and an ending condition (@core-establishing-recording). Otherwise, treat it as established for the scene.

Ask a question once. Ask it again only after materially new information or circumstances change what is plausible, and then it is a new question. For open-ended prompts, use Module C's tables; the Oracle answers yes/no questions only.

=== I.6 Example <mod-oracle-example>
#emph[Wording example, not a new rule.]

- #strong[Question.] Dara's player asks whether the ferry still runs after dark. The table agrees it is likely: target 10.
- #strong[Roll.] The Complication die shows 4 and the other die 9, total 13. That meets the target. The Complication die is lower, so it is a Clean Success: #emph[Yes], and the ferry is running.
- #strong[Follow-up.] She asks whether the ferryman will carry them without questions. The table agrees it is unlikely: target 16. The Complication die shows 12 and the other die 5, total 17. The Complication die is higher: a Success with Complication, so #emph[Yes, but]. Her player proposes that he asks for a favour later, and the table agrees. Nothing in the rider hurts anyone, so it needs no severity.

=== I.7 Odds Reference <mod-oracle-odds>
Chance of each answer by likelihood. Figures assume fair dice, no bonus dice, no Tychē and the mandatory Complication-die rule.

#figure(table(columns: (24%, 15.2%, 15.2%, 15.2%, 15.2%, 15.2%),
  table.header([Answer], [Very likely], [Likely], [Even], [Unlikely], [Very unlikely]),
  [Yes, and], [6.2%], [5.6%], [4.2%], [3.5%], [2.1%],
  [Yes], [41.7%], [34.7%], [25.0%], [13.9%], [6.2%],
  [Yes, but], [41.7%], [34.7%], [25.0%], [13.9%], [6.2%],
  [No, but], [4.2%], [11.1%], [20.8%], [31.9%], [39.6%],
  [No, and (complication)], [4.2%], [11.1%], [20.8%], [31.9%], [39.6%],
  [No, and (critical)], [2.1%], [2.8%], [4.2%], [4.9%], [6.2%],
))

Matching dice occur 1 time in 12, as in any roll. The likelihood decides how that match splits between Yes, and and No, and.

=== I.8 Open Rulings <mod-oracle-open>
The module doesn't cover these. Rule them at the table; they aren't permission to add effects, costs or resets.
- Whether Oracle rolls may take Weal or Woe bonus dice. This draft allows none.
- Whether a table should cap Tychē Invokes on Oracle rolls.
- Who narrates a rider when the asker and the table disagree and there is no GM.
- Whether yes/no answers in a solo game need an extra danger source. Failure alone generates no Woe (@core-outcomes).
]
