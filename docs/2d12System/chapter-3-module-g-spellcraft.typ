#import "common.typ": *

== Module G --- Spellcraft

#columns(2, gutter: 6mm)[
Use this module when magic should feel like a craft: something learned in parts, worked through a brew, a circle or a knotted cord, and never quite safe. Every spell is built from three parts: an #strong[Element] (what it touches), an #strong[Art] (what it does) and a #strong[Conduit] (how it is worked). Players combine them on the spot, or cast a #strong[rote], a written spell that is slightly easier to cast.

The module adds no new Effects. Every spell resolves through a normal roll, normal Effects and normal complications. It replaces the Arcana Adept's Domain (G.1), adds three optional costs (G.8) and one optional patron Favour (G.10). Tech Adepts, Weird Focuses and other casters keep their own rules.

// PLAYTEST: the whole module is a proposal. Rote benefits, the Magic Truth ratings and the optional costs need testing.

=== G.1 Who Can Cast <mod-spell-who-casts>
A caster knows #strong[components]: Elements, Arts and Conduits. A character can cast a spell only when they know all three of its components.

- #strong[Arcana Adepts.] Spellcraft replaces Domain (Generic Playbooks @pb-adept-core-feature). Start with 1 Element, 1 Art, 1 Conduit and 1 more component of any kind, and 2 rotes built from them.
- #strong[Adept abilities.] A spell counts as a working for every Adept ability. #emph[★ Second Domain] instead teaches 2 new components and 1 rote.
- #strong[New components.] Spend an Advance (@core-spending-xp) to learn 1 component. Gain 1 rote that uses it.
- #strong[Other characters] can take Witch Talent (below) or a Weird Focus the table approves.

#strong[Witch Talent.]

#ability(
  trigger: [You cast your one known rote.],
  cost: [Take this ability as an Advance. Each casting costs the normal spell price (G.4).],
  benefit: [Agree one rote with the GM. Cast it with Arcana under the normal casting rules (G.4).],
  limit: [You know no components, so you can't improvise or learn other rotes. If you later learn all three of the rote's components, this ability becomes those components.],
)

=== G.2 The Three Parts <mod-spell-three-parts>
Name a spell #strong[Element-Art Conduit]: a #emph[Fire-Warding Circle], a #emph[Beast-Dominating Taglock], a #emph[Dream-Divining Tool]. The parts don't fix the result. A Fire-Conjuring Brew might be a bottle that glows all night or a lump that bursts into flame when thrown. Agree the result before rolling.

#strong[Elements] set reach. The Element is what the spell acts on, even when it passes through a person to get there: a draught that keeps the drinker from burning is Fire-Warding, not Blood-Warding. The Element sets what the GM treats as possible (@core-possibility-before-difficulty).

#figure(table(columns: (22%, 78%),
  table.header([Element], [Touches]),
  [*Air*], [Wind, breath, weather, sound and scent carried on the air],
  [*Beast*], [Animals and the animal in people: instinct, hunger, the hunt],
  [*Blood*], [Bodies, kinship, illness, wounds and lineage],
  [*Dream*], [Sleep, visions, illusions and the unseen folk of those places],
  [*Earth*], [Stone, soil, metal, caves and the fixed shape of land],
  [*Fire*], [Flame, heat, light and burning],
  [*Hearth*], [Homes, thresholds, guests and household goods],
  [*Name*], [Names, words, oaths, records and reputations],
  [*Plant*], [Growing things, wood, herbs, harvest and rot],
  [*Shade*], [Darkness, shadow, concealment, the dead and their memory],
  [*Water*], [Rivers, rain, tides, ice and drowning],
  [*Wyrd*], [Luck, fate, omens, curses and the threads between events],
))

#strong[Arts] set which Effects a spell can buy (@core-effects). An Art grants no Effect by itself; Power buys it. Any spell can also buy Extra Feat for a second goal within the same Element.

#figure(table(columns: (25%, 30%, 45%),
  table.header([Art], [Effects it can buy], [In the fiction]),
  [*Conjuring*], [Create; Attack], [Call the Element into being; hurl what you called],
  [*Banishing*], [Weaken; Restore; Disrupt], [Drive it out, dispel it, break its hold],
  [*Divining*], [Discover], [Read, find, foresee, question],
  [*Dominating*], [Create; Weaken; Advance], [Command, move, shape or silence what's there],
  [*Infusing*], [Enhance; Attack], [Pour its qualities into someone: strength or curse],
  [*Warding*], [Enhance; Create; Weaken], [Shield against it, bar it, hold it back],
))

#strong[Conduits] set how the spell is worked: what it needs, how long it takes and what it can reach. Roll when the spell takes effect, not when the conduit is made.

#figure(table(columns: (17%, 43%, 40%),
  table.header([Conduit], [Requires], [Reaches]),
  [*Brew*], [Fire, a vessel and an hour, during a rest or downtime. One dose.], [Whoever drinks, eats or is splashed with it],
  [*Circle*], [A few minutes to draw or lay it. It can't be drawn during a scripted conflict.], [Everyone and everything inside the circle],
  [*Poppet*], [An effigy made over an evening, marked to stand for one target.], [That target, wherever the GM agrees the link holds],
  [*Rite*], [10 minutes per participant: words, song or movement.], [The participants and those who witness it],
  [*Taglock*], [A piece of the target: hair, blood, a written name. It's used up.], [That target, at any distance the GM agrees],
  [*Tool*], [A marked object you made: a knife, wand, charm or bell.], [What the tool touches or points at],
))

A Tool is the only Conduit that works at the speed of a scripted conflict without preparation. A prepared Brew, Circle, Poppet or Taglock can be used in a conflict if it was made before the conflict began.

=== G.3 The Magic Truth <mod-spell-magic-truth>
At session zero, choose one Campaign Truth about magic (@core-scale). It tells the GM which Risky rating to call for every spell (@core-risky-rolls).

#figure(table(columns: (34%, 18%, 48%),
  table.header([Campaign Truth], [Spells are], [Feel]),
  [#emph[Magic Is Quiet]], [Not Risky], [A steady craft. Only rolled complications cause backlash],
  [#emph[Magic Is Wary]], [Risky 1], [The default. It bites now and then],
  [#emph[Magic Is Hungry]], [Risky 2], [Every spell is a gamble],
  [#emph[Magic Is Wild]], [Risky 3], [Power always comes at a price],
))

A Site or Region Truth can raise or lower the rating for spells cast there (#emph[The Veil Is Thin at Hob's Barrow]), to a maximum of Risky 3. The GM may still spend 1 Woe to raise a roll's rating (@core-risky-rolls). A rote doesn't change it.

=== G.4 Casting a Spell <mod-spell-casting>
+ #strong[Declare the spell.] Name its Element, Art and Conduit, the target, the goal and how long it lasts. The GM confirms the spell is possible (@core-possibility-before-difficulty) and that its Conduit's requirement is met.
+ #strong[Set the roll.] The GM sets the Difficulty by the spell's scope, using the working table (Generic Playbooks @pb-adept-core-feature), names one or two dangers from G.6 and calls the Risky rating (G.3).
+ #strong[Pay the price.] Pay #strong[1 Pneuma] before rolling, plus any Effort.
+ #strong[Roll 2d12 + Arcana + modifiers.] The spell's Element counts as a relevant tag, supplying Tag Power (inside the +2 cap).
+ #strong[Buy the result.] On a success, spend Power on Effects the Art permits, at their normal cost. Unspent Power becomes Weal.
+ #strong[Resolve backlash.] Any complication on a spell, from the dice or the Risk die, is a #strong[backlash] (G.6).

#strong[In a scripted conflict,] a spell uses a permitted scripted action and buys only what that action permits (@core-actions-effects). Scope decides only whether the spell fits and what it can affect; it doesn't change the Difficulty. The Art never adds permission.

#strong[Stronger spells cost more Power, not new rules.] More harm is more Attack tiers. A longer-lasting Create pays +1 Power to ignore the scene's end. A wider spell uses Area Effects (@core-area-effects) or an explicit ability such as #emph[★ Unleash]. Lasting change above scene scale needs a ritual or a clock (Module C.6).

=== G.5 Rotes <mod-spell-rotes>
A #strong[rote] is a spell written down and practised until it's familiar. Record its name, its three components, its target, its Effect and scope, its duration and its usual danger: #emph[Ember Ring] --- Fire-Warding Circle --- everyone inside --- Create a Situational Condition --- Significant --- the scene --- Weariness.

- #strong[Cast as written.] A rote follows G.4 and adds #strong[one free bonus die] (@core-bonus-dice-effort), the same way a Specialisation does. It counts toward the +2 cap and gives no substitute benefit at the cap. It works the same inside and outside scripted conflicts.
- #strong[Stacking.] The rote die and a Specialisation die can both apply to one casting, within the +2 cap.
- #strong[Change it and it's improvised.] A different target type, Effect, scope or Conduit makes it an ordinary spell.
- #strong[Learning rotes.] Learn a rote you have all the components for from another caster in a day of instruction, or from a written copy in three days. With Module D, either takes one endeavour. You can also write up an improvised spell you've cast successfully as a rote in the same time.

// PLAYTEST: rote die. Track how often casters reach the +2 cap with it, and whether rotes crowd out improvised spells.

=== G.6 Dangers and Backlash <mod-spell-dangers>
Before the roll, the GM names the danger: what could go wrong with this spell (@core-roll). Choose one or two that fit the Element and Conduit. A backlash is an ordinary complication drawn from a named danger. Its severity is stated before you respond (@core-doubles).

#figure(table(columns: (26%, 25%, 24%, 25%),
  table.header([Danger], [Minor], [Moderate], [Major]),
  [*Affliction*], [A rash, a sour taste], [#emph[cursed −2]], [#emph[transformed −3]],
  [*Delay*], [It takes hold a moment late], [It waits for a trigger], [It hangs until undone],
  [*Displacement*], [Slightly off target], [Hits a nearby ally or object], [Lands somewhere it shouldn't],
  [*Expense*], [Extra reagents used up], [The Conduit is spent or broken], [A cherished tool is ruined],
  [*Helplessness*], [Entranced for a moment], [#emph[entangled −2]], [Senseless until woken],
  [*Injury*], [Singed, cut, bruised], [#emph[burned −2]], [#emph[wounded −3]],
  [*Peril*], [Something notices], [A new hazard starts], [A new threat arrives],
  [*Strangeness*], [Candles gutter, milk sours], [Onlookers are frightened], [It's seen and remembered],
  [*Weariness*], [#emph[winded −1]], [#emph[drained −2]], [#emph[spent −3]],
))

You can buy off a backlash with Woe, mitigate it with surplus Power or Resist it, as for any complication (@core-doubles). Spellcraft backlash is the complication itself; unlike Domain Backlash, it adds no second consequence.

=== G.7 Limits <mod-spell-limits>
- A spell buys only the Effects its Art permits, at the normal cost.
- A spell grants no free Power, Weal or Tychē Points beyond its Element's Tag Power. A Blessing (G.10) is the one exception: it carries its own listed Power.
- Spells can't undo being Taken Out or raise the dead. A spell that claims to is a plot device, not a rule.
- A Truth above scene scale needs a ritual or a clock, as for any Create (@core-effects).

=== G.8 Optional Costs <mod-spell-optional-costs>
Use any, all or none. Each replaces nothing in G.4; it adds a price.

#strong[Corruption.] Each caster has a 6-box Corruption track. Mark 1 box when you take a backlash you didn't buy off or reduce to none. At 3 boxes, the player and GM agree a #strong[corruption tag] that shows the craft's mark (#emph[frost follows her]). It's an additional double-sided tag (@core-tags): it can supply Power when relevant or be compelled (@core-tyche-points). It stays when the track clears. At 6 boxes, take a Pneuma Scar (@core-tier-6-scars) and clear the track. Each downtime stay (Module D) clears 1 box; without Module D, a week of rest does.

#strong[Vow.] Use with Corruption. A caster with marked boxes may swear a Vow to clear them faster. It adds no currency; it spends the Goal you would write anyway (Module D.2).

// PLAYTEST: the Vow's 3-box clear and the cost of losing your free Goal. Track how often Vows break, and whether casters always keep one running.
- #strong[Swear it.] During a downtime stay (Module D), before a witness who can hold you to it: a temple, a patron or an elder witch. Spend 1 Check; no roll is needed. Without Module D, swear it during a week of rest.
- #strong[It is your Goal.] The Vow is the Goal you write for the next expedition (@core-beliefs-goals-instincts): a concrete deed with a recognisable completion point that advances a Belief. It takes your Goal slot, so you write no other.
- #strong[Pledge the boxes.] Clear up to 3 marked boxes at once, in place of the stay's usual 1. Mark them #emph[pledged] instead of erasing them. Pledged boxes count as clear while the Vow stands.
- #strong[Keep it.] When the Goal is accomplished, the pledged boxes stay clear for good.
- #strong[Break it.] If you abandon the Vow, knowingly act against it, or rewrite it as a Goal that no longer fits, every pledged box is marked again. If that brings the track to 6, take a Pneuma Scar (@core-tier-6-scars) and clear the track, as usual. If the fiction makes the Vow impossible through no fault of yours, the witness or the GM may release you, and the boxes stay clear.
- #strong[One at a time.] A caster has one Vow. Swear a new one only after the last is kept, released or broken.

#strong[Debt.] A spirit, patron or older witch pays the Pneuma price for you. Record a favour you owe them (Module E.7); without Module E, record the Truth #emph[Owes a Debt to the Bramble Mother] until it's settled. A creditor never pays for a spell against itself.

#strong[Blood Price.] Pay the spell's price from Sōma instead of Pneuma. The spell is Risky 1 higher (maximum 3).

=== G.9 Example <mod-spell-example>
#emph[Wording example, not a new rule.]

- #strong[Situation.] Wren, an Arcana Adept, knows Fire, Warding, Circle and Brew. The campaign uses #emph[Magic Is Wary]. The barn the party is sheltering in catches fire, and they need to reach the far door through smoke and heat. This isn't a scripted conflict.
- #strong[Spell.] Her rote #emph[Ember Ring]: a Fire-Warding Circle she scratches in the ash around the party. Its scope is Significant, so the Difficulty is Standard 15. As a rote it adds one free bonus die. The GM names the danger, Weariness, and calls it Risky 1. Wren pays 1 Pneuma.
- #strong[Roll.] She rolls 3d12 keep 2. The Complication die shows 9 and the other dice show 8 and 5. She retains the 9 and the 8 and discards the 5. The total is 17, plus Arcana +4, is 21. The Complication die is higher, so it's a Success with Complication. The Risk die shows 6, so Risky 1 triggers nothing.
- #strong[Power.] Fire is a relevant tag (+1), plus 1 for success, plus 2 for 6 points above Difficulty (two full 3 points): 4 Power.
- #strong[Buy.] Warding can buy Create. She spends 2 Power on #emph[ember ring 1] --- Situational Condition/1 --- those inside the circle crossing the burning barn --- ends when they leave the circle or the scene ends. 2 Power is surplus.
- #strong[Backlash.] The GM states a moderate Weariness backlash: #emph[drained −2]. Wren spends 1 surplus Power to reduce it to minor, and takes #emph[winded −1]. Under the optional Corruption cost she'd also mark 1 box, because she didn't reduce it to none.
- #strong[Afterward.] Wren has spent 1 Pneuma. Her last 1 Power becomes Weal. #emph[winded −1] recovers normally.

=== G.10 Patron Favour (Optional) <mod-spell-patron-favour>
// PLAYTEST: the whole option is a proposal. Check how often casters hold Favour, whether it makes Magic Is Hungry and Magic Is Wild trivial for patron casters, and whether the Blessing's 2 Power is too generous.
Use this option when a caster's power comes from a patron: a god, a spirit, an order or an elder witch. It adds no pool and no currency. #strong[Favour] is a yes-or-no standing: you hold it or you don't.

#strong[The patron.] Record the patron as a character Truth (@core-establishing-recording):
- Its name, 2 or 3 #strong[tenets] (short, observable conduct, such as #emph[never refuse a hungry guest]) and 2 or 3 Elements it holds, its #strong[domain].
- A #strong[patron tag]: an additional double-sided tag (@core-tags), like the corruption tag in G.8 (#emph[Sworn to the Bramble Mother]). It can supply Power when relevant or be compelled (@core-tyche-points).

Tenets are not Beliefs. Breaking one costs Favour, and never earns or costs a Tychē Point. Acting against a Belief still carries no automatic penalty (@core-reviewing-beliefs-instincts).

#strong[Gaining Favour.] Accept a compel on your patron tag whose complication follows from a tenet. If you don't hold Favour, gain it, in addition to the Tychē Point. Compelling yourself counts. Refusing the compel pays the usual Tychē Point and gains no Favour. Record Favour as a Truth: #emph[In Favour of the Bramble Mother], scoped to the patron's domain and ending when it is spent or lost.

#strong[Holding Favour.] While you hold Favour, your spells in the patron's domain aren't Risky: the GM calls no Risk die for them, whatever the Magic Truth says (G.3). Apply this before other changes, such as Blood Price (G.8). The GM may still spend 1 Woe to make the roll Risky 1 (@core-risky-rolls). Complications on the dice still cause backlash; only the independent Risk die is removed.

#strong[Spending Favour: a Blessing.] Before rolling, spend Favour on a spell in the patron's domain that the GM would set at Hard 18 or lower. The spell succeeds automatically (@core-outcomes):
- Pay the usual Pneuma price. No roll, no Risk die and no backlash.
- The spell generates 2 Power plus its Element's Tag Power. Buy Effects with it as normal.
- In a scripted conflict, it keeps its permissions, stakes and assigned turn.
- The Favour ends.

A spell above Hard 18 can't be a Blessing, but holding Favour still removes its Risk die.

#strong[Faltering.] When you would knowingly act against a tenet at a moment that matters, the GM says so before you commit, and you may choose. If you do, you lose Favour at once. You can't regain it until you accomplish a Goal that makes amends, one that the GM and player agree.

#strong[Limits.]
- Favour grants no Tychē Points, Weal or Woe, and it doesn't clear Corruption.
- One patron at a time. Favour applies only to spells in that patron's domain.
- A Debt (G.8) owed to your own patron doesn't change any of this.

#strong[Open rulings.]
- Whether a downtime endeavour, such as tending a shrine, can also earn Favour.
- Whether a table should cap how many Blessings a caster can have per session.
- Whether a patron's tag counts toward the tag cap. This draft treats it as additional, like the corruption tag.

#strong[Sources.] Module G adapts the Element, Art and Conduit structure and the list of dangers from #link("https://levikornelsen.itch.io/witchery")[Witchery: A System of Magic for Tabletop Roleplaying]."Some text is from Witchery by Levi Kornelsen; used with permission." G.8's Vow and G.10 adapt the ideas of the Cultist's Favour in #emph[Tales of Argosa] (Pickpocket Press) and of temple vows in #emph[Witches of the Wenderweald] (Odinson Games).
]
