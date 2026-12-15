#import "tod-common.typ" : *
== 6. Occult Focuses
=== 10. Sends the Mind Abroad ◈
#quote(block: true)[
A sliver of old-work sits behind your ear. A teacher set it there, or a household surgeon, or you woke with it. When you close your eyes, your mind slips into whatever old works still run around you: the glass eyes in estate walls, the door that remembers every hand, the speaker in the chapel roof. Folk call it walking abroad.
]

- #strong[PC link:] "\[PC\] watches over my body when I go walking. I trust no one else."
- #strong[Old works only:] you sense only through old-world works that still run: lenses, doors, speakers, instruments and the relays between them. Where none run, you are blind and deaf.
- #strong[Under open sky:] beyond your relays, the moving lights can carry you (Frontier Rules §9.3). At the start of a scene under open sky, roll a d12: on #strong[9+] one is overhead, and you can use this Focus through it for that scene. Each time, the GM may compel a tag (someone else is looking too) or spend 1 Woe to have you noticed.
- #strong[Tags:]

#h(20pt)#emph[My Mind Rides the Old Wires]

#pad(left: 40pt)[Power: See and hear through working old-world works, or use them through your senses. \
    Compel: Someone else is looking through the same works.]

#h(20pt)#emph[My Body Lies Helpless]

#pad(left: 40pt)[Power: Plan around a vulnerable body: a hiding place, a trusted watcher. \
    Compel: Your body is found while you are away.]

#figure(
  [#table(
    columns: (7%, 18%, 75%),
    align: (auto,auto,auto,),
    table.header([Tier], [Ability], [Effect],),
    table.hline(),
    [1], [#strong[Walk Abroad];], [#ability(
      trigger: [You close your eyes and send your senses into the working old works around you.],
      cost: [Returning costs #strong[1 Pneuma].],
      benefit: [Range about 1 km. You use Occult for Stealth and Notice while you're out.],
      limit: [Your body is helpless and can't take physical actions while your senses are abroad. This is a fictional restriction, not Impede or a tiered status. You may still pursue a conflict objective through your projected senses. Projection alone removes no participation or Disposition.],
    )],
    [2a], [#strong[Feedback];], [#ability(
      trigger: [You Attack through a speaker, lamp or screen in the target's scene.],
      cost: [1 Pneuma.],
      benefit: [Attack with Occult. You may buy a mental status (#emph[terrified], #emph[dazed]) as the Attack's status Effect, even on vampires.],
      limit: [This is explicit permission to inflict those statuses. It grants no additional scripted turn.],
    )],
    [2b], [#strong[Read What It Saw];], [#ability(
      trigger: [An old work is in reach.],
      cost: [No additional cost.],
      benefit: [Ask it #strong[2 free Discover] questions about what it saw or heard (a door's record of hands, a lens's memory). Or speak through it to a bled or frightened person and Restore their fear statuses.],
      limit: [Once per scene. It restores no pools or Disposition, refreshes no injury trade and erases no Scars.],
    )],
    [3a], [#strong[Long Wire];], [#ability(
      trigger: [You use Walk Abroad along working relays.],
      cost: [No additional cost.],
      benefit: [Your range becomes a day's ride along working relays. You can bring one willing ally's senses with you while they touch you.],
      limit: [Working relays only.],
    )],
    [3b], [#strong[★ Take the Hand];], [#ability(
      trigger: [An old-world machine in reach can move (a guardian, a lift, a turret, a loader).],
      cost: [1 Pneuma for each exchange you hold it.],
      benefit: [Take hold of the machine and Fight with it, using your skills.],
      limit: [Once per scene. One machine. The machine takes harm as normal.],
    )],
  )]
  , kind: table
  )

=== 11. Keeps the Old Faith
#quote(block: true)[
Crosses don't burn anything, whatever the stories say. But the rites are older than anyone can explain, the faithful stand together, and some vampires still believe. You keep the old ways anyway.
]

- #strong[PC link:] "\[PC\] doesn't believe, but they carry the cross I gave them."
- #strong[Tags:]

#h(20pt)#emph[The Faithful Follow Me]

#pad(left: 40pt)[Power: Rally believers, claim sanctuary or lead a rite. \
    Compel: The faithful expect you to lead, in a fight or at a funeral.]

#h(20pt)#emph[Bound by the Old Laws]

#pad(left: 40pt)[Power: Steady yourself with prayer, or keep a vow under pressure. \
    Compel: You can't refuse sanctuary or lie under oath.]

#figure(
  [#table(
    columns: (7%, 18%, 75%),
    align: (auto,auto,auto,),
    table.header([Tier], [Ability], [Effect],),
    table.hline(),
    [1], [#strong[Holy Symbol];], [#ability(
      trigger: [You show your cross while you or an ally faces a vampire who #emph[believes the old stories] (Frontier Rules §8.1).],
      cost: [The normal Enhance cost.],
      benefit: [Create the protective personal status #emph[warded +X] on yourself or an ally who can see the cross. When a warded ally Resists that vampire's supernatural harm, such as its Presence, they reduce it by #strong[1 tier], and #emph[warded +X] drops by 1. The ward ends at 0. Against vampires who don't believe, the cross does nothing, but you and allies who can see it gain #strong[+1 Pneuma Edge] to Resist fear.],
      limit: [Once per scene. #emph[warded +X] is never a roll modifier, and it works only against that vampire's supernatural harm. It doesn't cancel shared Disposition loss, running-dry statuses or accepted payments, and grants no additional scripted action.],
    )],
    [2a], [#strong[Consecrate];], [#ability(
      trigger: [You spend a scene in prayer over water or blades.],
      cost: [The scene, and silver for the water.],
      benefit: [Blessed water and blades count as #emph[silvered] (Frontier Rules §8.1) until the next dawn.],
      limit: [The silvered benefit only: no killing method, and no status on ordinary conflict Attacks.],
    )],
    [2b], [#strong[Last Rites];], [#ability(
      trigger: [You speak a prayer your allies can hear.],
      cost: [No additional cost.],
      benefit: [Each ally who can hear restores #strong[2 Pneuma] and gains #strong[+1 Pneuma Edge] to Resist fear until the scene ends.],
      limit: [Once per scene. Pools only: it clears no statuses and restores no Disposition or Scars. Maximum 3 Edge.],
    )],
    [3a], [#strong[Sworn Truce];], [#ability(
      trigger: [You swear an oath before witnesses (sanctuary, a truce, safe passage).],
      cost: [The Create costs #strong[1 Power less], to a minimum of 1.],
      benefit: [Create a Truth for the oath. While it holds, believers and anyone bound by custom must defy a compel to break it.],
      limit: [Once per session. You can't lie under it.],
    )],
    [3b], [#strong[★ Holy Ground];], [#ability(
      trigger: [You sanctify a place.],
      cost: [The normal Create price (2 Power).],
      benefit: [Create the Truth #emph[Holy Ground] for the scene. Believers can't enter without defying a compel, and every vampire Woe spend there costs #strong[+1] while the faithful stand together.],
      limit: [Once per session. It doesn't alter Woe spends already paid or effects already resolved.],
    )],
  )]
  , kind: table
  )
