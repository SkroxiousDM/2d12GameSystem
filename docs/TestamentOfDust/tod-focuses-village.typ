#import "tod-common.typ" : *
== 7. Village Focuses
=== 13. Holds the Line Until Dawn
#quote(block: true)[
All you have to do is survive the night. You've done it before.
]

- #strong[PC link:] "\[PC\] and I held a door together once, all night. Neither of us talks about it."
- #strong[Tags:]

#h(20pt)#emph[Stubborn as Stone]

#pad(left: 40pt)[Power: Stand your ground, hold a door or outlast a siege. \
    Compel: You won't retreat when you should.]

#h(20pt)#emph[I've Seen the Sun Come Up Before]

#pad(left: 40pt)[Power: Keep calm through a long night, and steady others. \
    Compel: You wait for dawn when you should act.]

#figure(
  [#table(
    columns: (7%, 18%, 75%),
    align: (auto,auto,auto,),
    table.header([Tier], [Ability], [Effect],),
    table.hline(),
    [1], [#strong[Buy Time];], [#ability(
      trigger: [A successful roll delays the enemy during a night scene.],
      cost: [No additional cost.],
      benefit: [Tick the #strong[Dawn clock] (Frontier Rules §4.1) by 1.],
      limit: [Once per night.],
    )],
    [2a], [#strong[First Light];], [#ability(
      trigger: [The scene becomes #strong[Dawn].],
      cost: [No additional cost.],
      benefit: [Every ally restores #strong[3 points] to one pool.],
      limit: [Pools only: it clears no statuses and restores no Disposition or Scars.],
    )],
    [2b], [#strong[Stand Fast];], [#ability(
      trigger: [You defend a place or a person at night.],
      cost: [No additional cost.],
      benefit: [Your Edge counts as #strong[1 higher] when you Resist.],
      limit: [Maximum 3 Edge.],
    )],
    [3a], [#strong[Light a Fire];], [#ability(
      trigger: [You use flares, fire or faith to push back the dark.],
      cost: [No additional cost.],
      benefit: [Create #emph[false dawn 1] for one exchange (Frontier Rules §13), without spending Power.],
      limit: [Once per session.],
    )],
    [3b], [#strong[★ Not Until the Sun Rises];], [#ability(
      trigger: [You would be Taken Out at night.],
      cost: [When Dawn comes, take #emph[Weary] (Module B; without it, #emph[exhausted −2] until a night's rest) and a tier-4 physical status as accepted payments.],
      benefit: [You can't be Taken Out until Dawn.],
      limit: [Once per night. Prevention, redirection, Resistance and incidental clearing can't cancel the payments; once recorded, they recover normally. It doesn't restore shared Disposition or reverse a settled conflict outcome.],
    )],
  )]
  , kind: table
  )

=== 14. Forges Weapons Against the Night
#quote(block: true)[
Stakes that don't splinter, bolts that fly true, blades that can cut a vampire's neck. Every Hunter in the region knows your mark.
]

- #strong[PC link:] "I made \[PC\]'s weapon. I want it back in one piece."
- #strong[Tags:]

#h(20pt)#emph[My Stakes Never Break]

#pad(left: 40pt)[Power: Make, mend or judge weapons made to hurt the Kept, at forge or lathe. \
    Compel: Hunters bring you work you can't refuse.]

#h(20pt)#emph[My Weapons Carry My Mark]

#pad(left: 40pt)[Power: Be recognised as a maker, and trade on the name. \
    Compel: A vampire traces a weapon back to you.]

#figure(
  [#table(
    columns: (7%, 18%, 75%),
    align: (auto,auto,auto,),
    table.header([Tier], [Ability], [Effect],),
    table.hline(),
    [1], [#strong[Hunter's Smith];], [#ability(
      trigger: [In the Players' Turn, you work on the party's weapons.],
      cost: [1 Check (Module B.4).],
      benefit: [Either give one weapon a distinctive quality from Core Rules §10.10, or arm the party with fine stakes (every ally has a #emph[stake] tag for the mission, 0 load).],
      limit: [One choice per Check.],
    )],
    [2a], [#strong[Silvered and Blessed];], [#ability(
      trigger: [You make a weapon.],
      cost: [No additional cost.],
      benefit: [It counts as #emph[silvered]. A blade you make also meets the blade requirement for beheading (Frontier Rules §8.1).],
      limit: [The #emph[silvered] benefit only: it adds no status to ordinary Attacks.],
    )],
    [2b], [#strong[Field Armourer];], [#ability(
      trigger: [You spend 10 minutes with suitable tools and access to the equipment.],
      cost: [No additional cost.],
      benefit: [Repair #emph[damaged] armour and broken weapons. Once per mission, one ally's armour takes a tier-4+ hit without being damaged.],
      limit: [Armour still doesn't reduce ordinary Disposition loss or accepted payments.],
    )],
    [3a], [#strong[Masterwork];], [#ability(
      trigger: [You make a weapon and name its owner.],
      cost: [No additional cost.],
      benefit: [One weapon you make may add #strong[+1 above the normal +2 tag cap] (maximum +3).],
      limit: [One weapon at a time.],
    )],
    [3b], [#strong[★ Old-World Steel];], [#ability(
      trigger: [In downtime, you work on a weapon.],
      cost: [An 8-segment downtime clock.],
      benefit: [Make a weapon artifact (Module A.2): 1 to 2 tags, a special ability agreed with the GM, depletion 1 in d12, and the quirk #emph[my weapons carry my mark]. You pay no Refresh to attune it.],
      limit: [One at a time. The normal attunement-slot limit still applies (Module A.2).],
    )],
  )]
  , kind: table
  )
