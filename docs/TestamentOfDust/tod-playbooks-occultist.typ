#import "tod-common.typ" : *
== 6. Occultist
#playbook-art-side("06-occultist.jpg", "Occultist playbook character art", dir: "art/playbooks/")[
#quote(block: true)[
Psychic, curse-witch, hypnotist, or scavenger of old-world machines. You use the powers the old world left behind, and the Frontier distrusts you for it.
]

#figure(
  [#table(
    columns: (25%, 75%),
    align: (auto,auto,),
    [#strong[Base pools (Sōm / Mēt / Psy / Pne)];], [7 / 8 / 9 / 12],
    [#strong[Edge];], [Pneuma 2 (Occult) or Psychē 2 (Science), plus 1 in any other pool],
    [#strong[Anchor skill];], [Occult (psychic powers, curses, sorcery) or Science (old-world machines, gadgets)],
    [#strong[Suggested skills];], [+4 Occult · +3 Old Lore, Will · +2 Notice, Medicine, Persuade · +1 Investigate, Empathy, Deceive, Science],
    [#strong[XP trigger];], [Address a challenge with your powers or old-world works],
  )]
  , kind: table
  )

#strong[Playbook tags (choose 2 of 6):]

#emph[Touched by Old-World Secrets]

#pad(left: 20pt)[Power: Recognise a relic or understand an old-world work. \
    Compel: The old world notices you, or something you touched keeps working.]

#emph[Disciplined Mind]

#pad(left: 20pt)[Power: Keep a working steady, resist intrusion or hold a thought under strain. \
    Compel: You refuse help or comfort because you must stay in control.]

#emph[I See What Others Can't]

#pad(left: 20pt)[Power: Notice a presence, a haunting or a working at play. \
    Compel: You see something that isn't there, or can't ignore it.]

#emph[Blessed by the Old Faith]

#pad(left: 20pt)[Power: Draw on old rites, hallowed ground or the trust of believers. \
    Compel: The faithful ask for a miracle, or the Kept notice the blessing.]

#emph[I Tinker With Old-World Machines]

#pad(left: 20pt)[Power: Coax a dead machine, jury-rig a relic or read its controls. \
    Compel: You pull apart something that was still working.]

#emph[Fluent in the Old Pacts]

#pad(left: 20pt)[Power: Read and compose charter-speech (Frontier Rules §10.2) or recognise a binding bargain. \
    Compel: An old pact claims you, or you spot its flaw too late.]
]

=== 6.1 Core Feature --- Domain (free)
Use the Adept's #strong[Domain] rules (Generic Playbooks §8.1) unchanged: workings with your anchor skill, scope sets Difficulty, each working costs 1 point from Pneuma (Occult) or Psychē (Science), and doubles on a failure cause backlash.

#strong[Setting Domains:]

#figure(
  [#table(
    columns: (46%, 54%),
    align: (auto,auto,),
    table.header([Occult Domains], [Science Domains],),
    table.hline(),
    [#emph[psychic force] (telekinesis, mind blasts)], [#emph[old-world machines] (command guardians, open doors)],
    [#emph[curses and hexes];], [#emph[weather control] (with a tower or device)],
    [#emph[dreams and nightmares];], [#emph[gravity];],
    [#emph[the astral self] (leave your body)], [#emph[energy weapons];],
    [#emph[puppets and dolls];], [#emph[holograms and illusion];],
    [#emph[beasts and familiars];], [#emph[bio-engineering] (grow, mutate, heal)],
    [#emph[shadows];], [#emph[dimensional pockets];],
    [#emph[the dead];], [#emph[sound and vibration];],
  )]
  , kind: table
  )

=== 6.2 Special Abilities
Use the Adept's special abilities (Generic Playbooks §8.2): Focused Channel, Ward, Sense the Unseen, Overchannel, Ritual, ★ Second Domain, ★ Unleash and the ◆ Ascendant capstone. #strong[Hex] replaces Bound Servant. Veteran abilities, ★ costs and the ability limits in Generic Playbooks §1.2 apply as normal.

#figure(
  [#table(
    columns: (5%, 20%, 75%),
    align: (auto,auto,auto,),
    table.header([\#], [Ability], [Effect],),
    table.hline(),
    [6], [#strong[Hex];], [#ability(
      trigger: [Before an NPC you can see makes a roll.],
      cost: [1 Tychē Point.],
      benefit: [That roll also brings a moderate complication, whatever the dice show.],
      limit: [Once per scene. The GM may cancel it by paying 2 Woe, the normal buyoff for a moderate complication (Core Rules §10.7), unless the hex works through a folk remedy the target believes in (#emph[believers], Frontier Rules §8.1).],
    )],
  )]
  , kind: table
  )

=== 6.3 Starting Equipment
#strong[Signature item (choose 1)]

#figure(
  [#table(
    columns: (11%, 89%),
    align: (auto,auto,),
    table.header([Option], [Item],),
    table.hline(),
    [#strong[A];], [#strong[Charm-bag of bones and hair] (0) --- #emph[focus for my workings] (Occult tag); once per scene, a backlash causes 1 tier less],
    [#strong[B];], [#strong[Old-world gauntlet] (1) --- #emph[focus for my workings] (Science tag); stores one cypher in addition to your Cypher Limit],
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
    [1], [Candles, chalk, and salt --- #emph[+1] on Ritual rolls],
    [1], [Mirror shards and a scrying bowl],
    [1], [Herbs, garlic, and wolfsbane],
    [1], [Grimoire or salvaged old-world manual],
    [1], [Tool roll and spare power cells (Science)],
    [1], [Pistol --- #emph[+1 Attack] (range)],
  )]
  , kind: table
  )

#strong[Always carried (0):] a ring, a pendant, or a tattoo that marks what you are.

=== 6.4 BIG Examples
- #strong[Belief:] "The vampires' power isn't evil; how they used it was." / "Every gift has a price, and I've already paid mine."
- #strong[Goal:] "Break the curse on the well before the next full moon." / "Get the estate's guardian machines to obey me."
- #strong[Instinct:] "Always look at a stranger's reflection." / "Never use my power in front of villagers."

#strong[Relationships:] Ally --- a teacher who vanished into an estate, a village wise-woman, an old-world machine that likes you. Rival --- a psychic Hunter from a rival crew, a household's occultist, a priest who calls you a witch.

#strong[Field guide:] Occultists read and argue over the hunters' field guide (Stalker §2.4). An Occultist may find that its causes are wrong; its observations are mostly right.
