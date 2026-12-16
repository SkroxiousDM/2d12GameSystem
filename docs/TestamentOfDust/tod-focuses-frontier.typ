#import "tod-common.typ" : *
== 8. Frontier Focuses
=== 16. Leaves No Name Behind
#quote(block: true)[
You ride in, do what needs doing, and ride out. People remember the stranger, not the name.
]

- #strong[PC link:] "\[PC\] is the only one who knows my real name."
- #strong[Tags:]

#h(20pt)#emph[Nobody Knows Where I Came From]

#pad(left: 40pt)[Power: Pass as a stranger, slip into a place unnoticed, or hear what strangers get told. \
    Compel: No one will vouch for you, and you have no one to call a friend.]

#h(20pt)#emph[Gone by Morning]

#pad(left: 40pt)[Power: Leave a place without being followed or traced. \
    Compel: You leave when you should stay.]

#figure(
  [#table(
    columns: (7%, 18%, 75%),
    align: (auto,auto,auto,),
    table.header([Tier], [Ability], [Effect],),
    table.hline(),
    [1], [#strong[The Stranger];], [#ability(
      trigger: [You arrive in a new town.],
      cost: [No additional cost.],
      benefit: [Ask one free Discover: people tell strangers things they'd never tell their neighbours. Bad reputation tags can't be used against you in a town you've never visited.],
      limit: [Once per town.],
    )],
    [2a], [#strong[Ride Out at Dawn];], [#ability(
      trigger: [You leave a town or a scene.],
      cost: [No additional cost.],
      benefit: [You leave with no pursuit.],
      limit: [Once per session. Only if no one is holding you. It doesn't reverse a settled outcome.],
    )],
    [2b], [#strong[The Stranger's Look];], [#ability(
      trigger: [You Intimidate a mob or minions.],
      cost: [No additional cost.],
      benefit: [You may use #strong[Sōma] for Intimidate Effort. On a success, they hold off for a scene.],
      limit: [Mobs and minions only. Once per scene.],
    )],
    [3a], [#strong[Many Names];], [#ability(
      trigger: [You use an alias.],
      cost: [No additional cost.],
      benefit: [Create an alias as a power tag. Deceive rolls using it are #strong[one Difficulty step easier] (−3).],
      limit: [Difficulty rolls only, never a versus test. One alias at a time.],
    )],
    [3b], [#strong[★ Legend Without a Name];], [#ability(
      trigger: [Opposition that has heard of you enters a conflict.],
      cost: [No additional cost.],
      benefit: [Rumours of you become the Region Truth #emph["A stranger rides the Frontier"]. Their Disposition starts #strong[−2] in the first conflict.],
      limit: [Once per session. A setup modifier: changing conflict type within the same struggle doesn't reapply it.],
    )],
  )]
  , kind: table
  )

=== 17. Rides With Family
#quote(block: true)[
Brothers, sisters, cousins: a Hunter clan that rides together, fights together, and splits every bounty.
]

- #strong[PC link:] "\[PC\] is my kin, by blood or by choice."
- #strong[Tags:]

#h(20pt)#emph[Blood Is Thicker]

#pad(left: 40pt)[Power: Count on kin, rally them or bargain for them. \
    Compel: Family comes before the contract.]

#h(20pt)#emph[We Fight as One]

#pad(left: 40pt)[Power: Coordinate with kin in the saddle or in a fight. \
    Compel: Your kin's quarrels become yours.]

#figure(
  [#table(
    columns: (7%, 18%, 75%),
    align: (auto,auto,auto,),
    table.header([Tier], [Ability], [Effect],),
    table.hline(),
    [1], [#strong[Family Tactics];], [#ability(
      trigger: [You Help your kin PC (from your PC link), or they Help you.],
      cost: [No additional cost.],
      benefit: [The Help costs #strong[0] pool points.],
      limit: [Relevance, bonus-dice limits and participation risks still apply.],
    )],
    [2a], [#strong[Kin Rider];], [#ability(
      trigger: [You take this ability.],
      cost: [No additional cost.],
      benefit: [An NPC sibling or cousin rides with you: a minion group of one with 2 power tags and 1 weakness.],
      limit: [One kin rider.],
    )],
    [2b], [#strong[Shared Spirit];], [#ability(
      trigger: [A conflict's setup.],
      cost: [No additional cost.],
      benefit: [Each participating kin on your side (PC or NPC) adds #strong[+1 Disposition].],
      limit: [Count each kin character once, and each kin group participant once, not every fictional member of a group. Joining later doesn't recalculate starting Disposition.],
    )],
    [3a], [#strong[Avenge My Kin];], [#ability(
      trigger: [A kin is Taken Out.],
      cost: [No additional cost.],
      benefit: [Gain a free bonus die on every roll against whoever did it until the scene ends.],
      limit: [The dice count toward the +2 cap.],
    )],
    [3b], [#strong[★ The Family Name];], [#ability(
      trigger: [You call on the clan.],
      cost: [No additional cost.],
      benefit: [Your clan is a Region Truth (#emph["Nobody crosses the \[name\] clan"]). A band of clan riders joins your side for the mission as a crew.],
      limit: [Once per session. The band is one participant in your side's script and rotation, with no Disposition track or injury trade of its own (Generic Focuses §1.3).],
    )],
  )]
  , kind: table
  )
