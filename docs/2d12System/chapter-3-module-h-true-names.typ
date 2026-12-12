#import "common.typ": *

== Module H --- True Names

#columns(2, gutter: 6mm)[
Use this module with Module G (Spellcraft) when names should hold power: a fae bargain-maker, a bound spirit, a demon in a cellar. Learn a creature's True Name a word at a time, guess what's missing, and command its owner, at a risk to your own name.

The module adds no new Effects and no new roll. Guessing and commanding are Name spells (@mod-spell-casting). Learning words uses Module F when the table has it.

// PLAYTEST: the whole module is a proposal. Guess Difficulties, the related-command step and the Exposure severities need testing.

=== H.1 Writing a True Name <mod-tn-writing>
A True Name is one declarative sentence that states the central truth of a creature, such as a fae, spirit or demon. It usually begins "I always" and runs 1d6+2 words. No two creatures share one. #emph[Example: I always drive a hard bargain.]

- The GM writes the name and records which words the party knows.
- A True Name is recorded like a Truth about its owner, but isn't one, and adds nothing to rolls.
- A True Name is never a core clue (Module F.1). Players can't act on words their characters haven't learned.

=== H.2 Learning Words <mod-tn-learning>
- #strong[Insight.] With Module F, a Probe or Buy can give a #strong[Word] as an Insight choice (@mod-what-insight-can-be). It reveals 1 word of a name the GM agrees the source can hold.
- #strong[Divination.] A Name-Divining spell can reveal a word the same way. The owner can oppose it (@mod-weird-methods).
- Without Module F, the GM places words in sources, bargains and dangerous places.

=== H.3 Guessing and Commanding <mod-tn-casting>
Both are Name spells (@mod-spell-casting): declare the Element, Art and Conduit, pay 1 Pneuma, roll 2d12 + Arcana and apply the Magic Truth's Risky rating (@mod-spell-magic-truth). Name counts as a relevant tag. Before the roll, the GM names the danger #strong[Exposure] (H.4).

#strong[Guess] (Name-Divining). Say the full sentence.

#figure(table(columns: (50%, 50%),
  table.header([Words missing], [Difficulty]),
  [1], [Standard 15],
  [2], [Hard 18],
  [3 or more], [Formidable 21],
))

On a success, buy Discover at its normal cost to confirm the guess. A confirmed name is known.

#strong[Command or summon] (Name-Dominating). Use only with a fully known name. The name serves as a Taglock for its owner at any distance, and it isn't used up (@mod-spell-three-parts). The GM sets the Difficulty by scope (@mod-spell-casting). A command related to the sentence is one step easier (−3 to the Difficulty). Power buys only the Effects Dominating allows.

Characters without Name and the needed Art can't guess or command.

=== H.4 Exposure <mod-tn-exposure>
Exposure is defined here only. It isn't a row in the Module G danger table (@mod-spell-dangers); the GM names it in addition to the dangers listed there.

#figure(table(columns: (33%, 34%, 33%),
  table.header([Minor], [Moderate], [Major]),
  [The owner senses it is being named], [The owner learns 1 word of your name], [The owner learns 2 words of your name],
))

Exposure is an ordinary complication: state its severity, then buy it off, mitigate it or Resist it (@core-doubles). Failure with a Benefit has no complication, so it exposes nothing. A caster with no True Name writes one the first time it's needed, by the same rules and with GM approval. If the table uses Corruption (@mod-spell-optional-costs), Exposure counts as backlash.

=== H.5 Sharpening <mod-tn-sharpening>
When the owner obeys a command unrelated to the sentence, it adds a limitation, qualification or restriction of 1d6 words.

- The caster no longer knows the full name and can't summon or command until they relearn it. Words already learned stay known.
- Later commands must fit the new sentence to count as related.
- The GM plays the owner to match the new sentence.
- Sharpening is a GM change. Weal and Woe can't buy it (@core-weal).

=== H.6 Example <mod-tn-example>
#emph[Wording example, not a new rule.]

- #strong[Situation.] The campaign uses #emph[Magic Is Wary], so spells are Risky 1. Imra, an Arcana Adept (Arcana +3), knows #emph[drive] and #emph[bargain] from an imp's name. Two words are missing.
- #strong[Spell.] She casts a Name-Divining Tool spell and pays 1 Pneuma. The GM names Exposure. Two missing words make it Hard 18.
- #strong[Roll.] The Complication die shows 8 and the other die 11 = 19, plus Arcana +3 = 22. The Risk die shows 4, so Risky 1 triggers nothing.
- #strong[Result.] The Complication die is lower, so it's a Clean Success. Power: 1 (Name tag) + 1 + 1 (4 above the Difficulty, one full 3 points) = 3.
- #strong[Buy.] She spends the Power Discover needs to confirm the guess. Any Power left becomes Weal.
]
