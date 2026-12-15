#import "tod-common.typ" : *
== 4. Hunter Focuses
=== 3. Hunts the Kept
#quote(block: true)[
Your trade is the hardest one on the Frontier: you kill vampires.
]

- #strong[PC link:] "\[PC\] was there for my first vampire kill. It went badly."
- #strong[Tags:]

#h(20pt)#emph[Knows Where They Hide]

#pad(left: 40pt)[Power: Track a vampire to its lair, or have the right stake, silver or fire to hand. \
    Compel: You walk into a trap because you were sure of the lair.]

#h(20pt)#emph[The Kept Know My Name]

#pad(left: 40pt)[Power: Draw a vampire out, or unsettle one. \
    Compel: A household sends retainers after you.]

#figure(
  [#table(
    columns: (7%, 18%, 75%),
    align: (auto,auto,auto,),
    table.header([Tier], [Ability], [Effect],),
    table.hline(),
    [1], [#strong[Know Your Quarry];], [#ability(
      trigger: [You study a vampire.],
      cost: [No additional cost.],
      benefit: [Discover one of its weakness tags without rolling.],
      limit: [Once per scene.],
    )],
    [2a], [#strong[Stake and Finish];], [#ability(
      trigger: [A vampire is #emph[staked] (Frontier Rules §8.1) and lethal stakes are established and announced.],
      cost: [No additional cost.],
      benefit: [You may attempt the finishing roll (Frontier Rules §5.2) without a prior killing method. The stake serves as one.],
      limit: [Once per scene. The roll is made normally, and the stake must still be in place. It doesn't skip the lethal-stakes announcement.],
    )],
    [2b], [#strong[Prepared Ground];], [#ability(
      trigger: [You succeed on a Maneuver and buy Create for a Truth or Condition that sets a trap against a vampire (a stake line, a sunlit room, a silvered snare).],
      cost: [No additional cost.],
      benefit: [The Create costs #strong[1 Power less], to a minimum of 1.],
      limit: [Once per scene.],
    )],
    [3a], [#strong[Find the Killing Way];], [#ability(
      trigger: [You upgrade a vampire's weakness tag into a killing method with Power (Frontier Rules §8.1).],
      cost: [No additional cost.],
      benefit: [The upgrade costs #strong[2 Power] instead of 3.],
      limit: [It doesn't change the 8-segment downtime route.],
    )],
    [3b], [#strong[★ The Hunter's Mark];], [#ability(
      trigger: [You mark a vampire you can see.],
      cost: [No additional cost.],
      benefit: [Until the scene ends, your allies' successful conflict Attacks against it remove #strong[1 additional Disposition], or, if an Attack inflicts a harmful status, raise that status by #strong[1 tier] (never both).],
      limit: [Once per scene. It adds no status to an ordinary Attack and doesn't improve finishing procedures.],
    )],
  )]
  , kind: table
  )

=== 4. Collects the Bounty
#quote(block: true)[
A Hunter is a professional. You take the job, you finish it, and you get paid.
]

- #strong[PC link:] "\[PC\] owes me their share of the last bounty."
- #strong[Tags:]

#h(20pt)#emph[Always Gets Paid]

#pad(left: 40pt)[Power: Haggle a fee, spot a bad client or call in a debt. \
    Compel: You take the money before you ask what the job is.]

#h(20pt)#emph[Proof in a Sack]

#pad(left: 40pt)[Power: Secure, carry or present proof of a kill. \
    Compel: Your trophies, or the weight of them, mark you as a target.]

#figure(
  [#table(
    columns: (7%, 18%, 75%),
    align: (auto,auto,auto,),
    table.header([Tier], [Ability], [Effect],),
    table.hline(),
    [1], [#strong[Professional];], [#ability(
      trigger: [A contract begins (Frontier Rules §10).],
      cost: [No additional cost.],
      benefit: [The party gains #strong[+1 Fortune]. Ask one free Discover: "What isn't the client telling us?"],
      limit: [Once per contract.],
    )],
    [2a], [#strong[Beat the Competition];], [#ability(
      trigger: [You make an Advance roll to obstruct a rival crew's project for your contract (Frontier Rules §10.1).],
      cost: [No additional cost.],
      benefit: [Remove #strong[1 extra segment] of the rival's progress.],
      limit: [Once per contract. The project must be known, and the segment is removed from that clock only.],
    )],
    [2b], [#strong[Bring Them In Alive];], [#ability(
      trigger: [You deliver a living quarry to the client.],
      cost: [No additional cost.],
      benefit: [The bounty is worth #strong[one wealth step more] (Frontier Rules §8.2).],
      limit: [Once per contract. Capture itself follows the conflict's stakes and outcome (Core Rules §10.12).],
    )],
    [3a], [#strong[My Reputation Precedes Me];], [#ability(
      trigger: [You haggle a contract fee in a Negotiation conflict (Frontier Rules §10.1).],
      cost: [No additional cost.],
      benefit: [Your reputation tag may add #strong[+1 above the normal +2 cap] (maximum +3). Clients pay half up front.],
      limit: [That tag only.],
    )],
    [3b], [#strong[★ The Big Score];], [#ability(
      trigger: [You complete a contract.],
      cost: [No additional cost.],
      benefit: [Choose one extra reward: an artifact from the quarry's hoard, a Region Truth in your favour, or a second bounty.],
      limit: [Once per session.],
    )],
  )]
  , kind: table
  )

=== 6. Seeks Revenge on a Vampire
#quote(block: true)[
A vampire took your family, your village, or your life as it was. You'll find it, and you'll end it.
]

- #strong[PC link:] "\[PC\] knows who I'm hunting, and promised to help me."
- #strong[Tags:]

#h(20pt)#emph[My Hate Keeps Me Warm]

#pad(left: 40pt)[Power: Push on through pain, cold or fear when the hunt is near. \
    Compel: You sacrifice sense, safety or someone close to you for the hunt.]

#h(20pt)#emph[I've Studied It for Years]

#pad(left: 40pt)[Power: Know your vampire's habits, houses and servants. \
    Compel: You assume it will act as it always has.]

#figure(
  [#table(
    columns: (7%, 18%, 75%),
    align: (auto,auto,auto,),
    table.header([Tier], [Ability], [Effect],),
    table.hline(),
    [1], [#strong[The One];], [#ability(
      trigger: [You name your vampire at creation.],
      cost: [No additional cost.],
      benefit: [You always know when you're within a day's ride of it. Once per session, ask a free Discover about it.],
      limit: [One vampire at a time. Name a new one only at a milestone.],
    )],
    [2a], [#strong[Cold Fury];], [#ability(
      trigger: [You Resist the named vampire's Presence, intimidation or fear.],
      cost: [The normal Resistance cost, reduced as below.],
      benefit: [The cost is #strong[0].],
      limit: [That vampire only.],
    )],
    [2b], [#strong[Nothing Held Back];], [#ability(
      trigger: [You burn a tag on a roll against the named vampire or its servants.],
      cost: [The tag stays burned until you recover it (Core Rules, burning a tag).],
      benefit: [The burn gives #strong[+2 Power] instead of +1.],
      limit: [That vampire and its servants only.],
    )],
    [3a], [#strong[Its Servants Die First];], [#ability(
      trigger: [A conflict against the named vampire's servants or retainers begins.],
      cost: [No additional cost.],
      benefit: [They start with #strong[−2 Disposition].],
      limit: [A setup modifier. Changing conflict type within the same unresolved struggle doesn't reapply it.],
    )],
    [3b], [#strong[★ This Ends Tonight];], [#ability(
      trigger: [You face the named vampire.],
      cost: [If it escapes you, gain a Pneuma Scar.],
      benefit: [Gain a free bonus die on every roll against it. Its finishing roll (Frontier Rules §5.2) is one Difficulty step easier (−3).],
      limit: [The bonus dice count toward the +2 cap. The reduction applies to Difficulty rolls only.],
    )],
  )]
  , kind: table
  )
