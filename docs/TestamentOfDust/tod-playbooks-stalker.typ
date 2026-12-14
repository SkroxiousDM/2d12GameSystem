#import "tod-common.typ" : *
== 2. Stalker
#playbook-art-side("02-stalker.jpg", "Stalker playbook character art", dir: "art/playbooks/")[
#quote(block: true)[
You hunt by day. While the vampire sleeps, you climb the estate walls, pick the locks, find the coffin, and open it.
]

#figure(
  [#table(
    columns: (25%, 75%),
    align: (auto,auto,),
    [#strong[Base pools (Sōm / Mēt / Psy / Pne)];], [8 / 12 / 8 / 8],
    [#strong[Edge];], [Mētis 2, plus 1 in Psychē or Sōma],
    [#strong[Anchor skill];], [Stealth],
    [#strong[Suggested skills];], [+4 Stealth · +3 Notice, Craft · +2 Athletics, Deceive, Shoot · +1 Fight, Science, Investigate, Old Lore],
    [#strong[XP trigger];], [Address a challenge with stealth or precision],
  )]
  , kind: table
  )

#strong[Playbook tags (choose 2 of 6):]

#emph[Light on My Feet]

#pad(left: 20pt)[Power: Climb, balance or cross a creaking floor. \
    Compel: You move quietly past a threat when an alarm was needed.]

#emph[Eyes in the Back of My Head]

#pad(left: 20pt)[Power: Sense you're being watched, spot an ambush or notice a change of guard. \
    Compel: You see watchers everywhere and lose time to false alarms.]

#emph[Steady Hands]

#pad(left: 20pt)[Power: Pick a lock, set a snare or work a stake or blade without a tremor. \
    Compel: Your steadiness has you doing delicate work while the others need help.]

#emph[I Know Estate Layouts]

#pad(left: 20pt)[Power: Guess where a hall, vault or servants' stair will be. \
    Compel: You trust a plan that the estate's builders changed.]

#emph[Forgettable Face]

#pad(left: 20pt)[Power: Blend into a crowd, pass as staff or avoid description. \
    Compel: No one remembers you when you need a witness or an ally.]

#emph[Patient as a Stone]

#pad(left: 20pt)[Power: Wait out a patrol, hold still for hours or choose the perfect moment. \
    Compel: You wait while something gets worse.]
]

=== 2.1 Special Abilities
Use the Furcifer's special abilities (Generic Playbooks §4.1): Ghost, Light Fingers, Infiltrator, Quick Reflexes, Escape Artist, ★ Flashback, ★ Deadly Precision and the ◆ Nobody Sees Me Coming capstone. #strong[Coffin Finder] replaces Opportunist, so the Furcifer's Shared Opening rule applies to Deadly Precision alone. Veteran abilities, ★ costs and the ability limits in Generic Playbooks §1.2 apply as normal.

#figure(
  [#table(
    columns: (5%, 20%, 75%),
    align: (auto,auto,auto,),
    table.header([\#], [Ability], [Effect],),
    table.hline(),
    [2], [#strong[Coffin Finder];], [#strong[Trigger:] You search an estate, ruin or lair for a vampire's resting place or weak point. \
      #strong[Cost:] No additional cost. \
      #strong[Benefit:] Ask one Discover question about where it sleeps or where the place is weakest, without rolling or spending Power. \
      #strong[Limit:] Once per location per session.],
  )]
  , kind: table
  )

#pagebreak()
=== 2.2 Starting Equipment
#strong[Signature item (choose 1)]

#figure(
  [#table(
    columns: (11%, 89%),
    align: (auto,auto,),
    table.header([Option], [Item],),
    table.hline(),
    [#strong[A];], [#strong[Wooden throwing needles] (1) --- #emph[+1 Attack] (range), #emph[silent];; can create #emph[staked] at range (Frontier Rules §8.1)],
    [#strong[B];], [#strong[Grapple-line gauntlet] (1) --- #emph[+1 Maneuver];, #emph[climbs any wall];; Advance a climbing or entry clock +1 per roll],
  )]
  , kind: table
  )

#strong[Playbook kit (declare during play)]

#figure(
  [#table(
    columns: (8%, 92%),
    align: (auto,auto,),
    table.header([Load], [Item],),
    table.hline(),
    [1], [Padded dark jacket (light armour)],
    [1], [Lockpicks and an old-world key-probe --- #emph[opens what's closed];, works on old-world locks at +1 step Difficulty],
    [1], [Long knives and garrotte --- #emph[+1 Attack];, #emph[+1 Feint];],
    [1], [Smoke pellets ×2 --- #emph[+1 Feint];; once per scene, create #emph[thick mist 1] for 1 Power less (minimum 1)],
    [1], [Climbing spikes and silk rope (15 m)],
    [1], [Hooded lantern and mirror shard --- by day, throws sunlight into a dark room (create #emph[Sunlit] for one exchange, 2 Power; Frontier Rules §8.3)],
  )]
  , kind: table
  )

#strong[Always carried (0):] wooden stake, soft-soled boots, a lucky coin.

=== 2.3 BIG Examples
- #strong[Belief:] "A vampire asleep is as mortal as anyone." / "Take what they stole, and leave nothing behind."
- #strong[Goal:] "Find the Countess's coffin before dusk." / "Steal the key-crystal from the estate vault."
- #strong[Instinct:] "Always find three ways out." / "Never be in the estate when the sun sets."

#strong[Relationships:] Ally --- a fence at the trading post, an estate servant who leaves the gate open, a mentor who taught you the walls. Rival --- a guardian machine you've escaped twice, a thief who works for the vampires, a Hunter who thinks stealth is cowardice.

=== 2.4 Lore Sidebar --- The Hunters' Field Guide
Hunters pass these notes from hand to hand. Give them to players as found knowledge. The guide is right about what hunters saw. Its explanations are another matter. The GM measures a vampire by threat rank (Frontier Rules §5.1), not by these classes. This handout changes no rules.

#sidebar("The Kinds of the Kept, as Hunters Tell It")[
#strong[Winterers.] The oldest and the worst. They go to ground for a generation and wake hungry enough to empty a village. Cunning, patient, and they know every family in the valley. #emph[Hunters say:] the old ones sleep by choice, to outlast their enemies. Find the sleeping place and burn it.

#strong[Strays.] Newly made, and it shows: clumsy, greedy, careless with their kills. They seldom last more than a few years. #emph[Hunters say:] the blood thins with every making, and a made one is a weak copy of its maker. Kill them young and you'll have little trouble.

#strong[Tapsters.] They take a little and leave you living, the way a tapster draws from a cask. Their donors wake dazed and remember nothing, and many go back willingly. They rarely kill. #emph[Hunters say:] their bite carries a sleeping venom. Never let one near your neck, and never trust a town that seems glad of them.
]

