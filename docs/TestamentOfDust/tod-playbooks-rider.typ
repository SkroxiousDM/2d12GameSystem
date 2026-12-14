#import "tod-common.typ" : *
== 5. Rider
#playbook-art-side("05-rider.jpg", "Rider playbook character art", dir: "art/playbooks/")[
#quote(block: true)[
Born in the saddle and raised on the open Frontier. You find the tracks, read the weather, and hit what you aim at.
]

#figure(
  [#table(
    columns: (26%, 74%),
    align: (auto,auto,),
    [#strong[Base pools (Sōm / Mēt / Psy / Pne)];], [11 / 11 / 7 / 7],
    [#strong[Edge];], [Sōma 1, Mētis 1, plus 1 in any pool],
    [#strong[Anchor skill];], [Frontier],
    [#strong[Suggested skills];], [+4 Frontier · +3 Ride, Shoot · +2 Notice, Athletics, Endure · +1 Stealth, Fight, Medicine, Old Lore],
    [#strong[XP trigger];], [Address a challenge with endurance or the land],
  )]
  , kind: table
  )

#strong[Playbook tags (choose 2 of 6):]

#emph[Never Lost]

#pad(left: 20pt)[Power: Find the way, keep your bearings or choose the route. \
    Compel: You trust your sense of direction over a guide, or won't turn back.]

#emph[I Read Tracks Like a Book]

#pad(left: 20pt)[Power: Follow a trail, age a track or read what passed. \
    Compel: You follow a trail that was laid for you.]

#emph[One With My Horse]

#pad(left: 20pt)[Power: Ride hard, calm a frightened animal or leave the saddle at a gallop. \
    Compel: Your mount's needs come before the party's.]

#emph[Dead-Eye]

#pad(left: 20pt)[Power: Make a long shot, steady a rifle or pick the one target. \
    Compel: You hold your fire too long, or can't stop at one shot.]

#emph[I Know the Weather]

#pad(left: 20pt)[Power: Read the sky, wind and dust for what's coming. \
    Compel: You commit to a forecast the sky then breaks.]

#emph[Desert-Tough]

#pad(left: 20pt)[Power: Go without water, endure heat or cold and keep moving. \
    Compel: You won't admit you're finished.]
]

=== 5.1 Special Abilities
Use the Explorator's special abilities (Generic Playbooks §7.1): Pathfinder, Forager, Tracker, Hunter's Eye, Ambusher, At the Helm, ★ Animal Companion and the ◆ One With the Wild capstone. #strong[★ Outrun the Night] replaces ★ Weather Sense. Your mount counts as your own vehicle for At the Helm. Veteran abilities, ★ costs and the ability limits in Generic Playbooks §1.2 apply as normal.

#figure(
  [#table(
    columns: (5%, 20%, 75%),
    align: (auto,auto,auto,),
    table.header([\#], [Ability], [Effect],),
    table.hline(),
    [8], [#strong[★ Outrun the Night];], [#ability(
      trigger: [A Chase begins against a vampire, its servants or another creature of the night.],
      cost: [No additional cost.],
      benefit: [Your side starts with #strong[+3 Disposition].],
      limit: [The bonus is a flat modifier (Generic Playbooks §1.2). It doesn't stack with At the Helm: use the larger bonus.],
    )],
  )]
  , kind: table
  )

#pagebreak()
=== 5.2 Starting Equipment
#strong[Signature item (choose 1)]

#figure(
  [#table(
    columns: (11%, 89%),
    align: (auto,auto,),
    table.header([Option], [Item],),
    table.hline(),
    [#strong[A];], [#strong[Long rifle with scope] (2) --- #emph[+1 Attack] (range), #emph[+1 Maneuver];],
    [#strong[B];], [#strong[Cyborg horse] (0, vehicle) --- #emph[never tires];, #emph[fast as the wind];, #emph[+1 Maneuver] in mounted Chases],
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
    [1], [Long duster and wide hat --- light armour; +1 Sōma Edge when Resisting #emph[Sun-Sick];],
    [1], [Canteens and water purifier --- Supplies +1 in deserts],
    [1], [Bedroll, rope, and tarp],
    [1], [Binoculars --- #emph[sees for kilometres];],
    [1], [Snares and trap kit],
    [1], [Crossbow and wooden bolts --- #emph[+1 Attack] (range), #emph[bolts are stakes];],
  )]
  , kind: table
  )

#strong[Always carried (0):] knife, flint striker, compass.

=== 5.3 BIG Examples
- #strong[Belief:] "The land tells the truth, even when people don't." / "A horse is worth more than most men."
- #strong[Goal:] "Track the retainers to their camp before nightfall." / "Get the party across the Sand Sea in three days."
- #strong[Instinct:] "Always water the horse first." / "Never ride the same trail twice."

#strong[Relationships:] Ally --- a horse-breeder, a desert nomad, a hermit who shares water. Rival --- a bandit chief on a cyborg horse, a rival tracker, a sand creature that took your old mount.
