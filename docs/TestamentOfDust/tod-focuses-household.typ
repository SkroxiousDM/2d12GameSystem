#import "tod-common.typ" : *
== 9. Household Focuses
=== 15. Once Served a Household
#quote(block: true)[
You were a household servant, a steward, a chosen companion, or a vampire's ward. You got out. The house hasn't forgotten.
]

- #strong[PC link:] "\[PC\] helped me escape the estate, and I never repaid them."
- #strong[Tags:]

#h(20pt)#emph[I Know Household Etiquette]

#pad(left: 40pt)[Power: Pass among servants, serve a table, or read a household's ranks. \
    Compel: You obey a vampire's command out of habit.]

#h(20pt)#emph[The House Still Has a Claim on Me]

#pad(left: 40pt)[Power: Be taken for one of the house's own. \
    Compel: The house calls you back, or its claim comes due.]

#figure(
  [#table(
    columns: (7%, 18%, 75%),
    align: (auto,auto,auto,),
    table.header([Tier], [Ability], [Effect],),
    table.hline(),
    [1], [#strong[Inside Knowledge];], [#ability(
      trigger: [You are in an estate of your former house.],
      cost: [No additional cost.],
      benefit: [Ask a free Discover. Once per session, ask a free Discover about any vampire's habits.],
      limit: [Once per scene in an estate.],
    )],
    [2a], [#strong[Pass as a Servant];], [#ability(
      trigger: [You are in a vampire estate.],
      cost: [No additional cost.],
      benefit: [Servants and guardian machines ignore you.],
      limit: [Until you act against them, or a vampire looks at you directly.],
    )],
    [2b], [#strong[Old Loyalties];], [#ability(
      trigger: [You call on a former fellow servant.],
      cost: [No additional cost.],
      benefit: [They help: a secret passage, a warning, a key, or a hiding place.],
      limit: [Once per session. It can't contradict resolved events or recalculate Superiority after setup.],
    )],
    [3a], [#strong[The Master's Secrets];], [#ability(
      trigger: [You name your former master.],
      cost: [No additional cost.],
      benefit: [You know one of its weakness tags. Upgrading it into a killing method (Frontier Rules §8.1) costs #strong[1 Power];.],
      limit: [That vampire only.],
    )],
    [3b], [#strong[★ Turncoat's Key];], [#ability(
      trigger: [You are in an estate of your former house.],
      cost: [No additional cost.],
      benefit: [Open any door or switch off any defence, without a roll.],
      limit: [Once per session. It grants no additional scripted turn and doesn't undo a resolved action or settled outcome.],
    )],
  )]
  , kind: table
  )

=== 16. Loves What It Should Hate
#quote(block: true)[
A vampire, a dhampir, a retainer, a monster. You love them anyway, and both worlds will make you pay for it.
]

- #strong[PC link:] "\[PC\] is the only one who knows about us."
- #strong[Tags:]

#h(20pt)#emph[Love Makes Me Brave]

#pad(left: 40pt)[Power: Find courage when protecting your beloved, or when speaking across the divide. \
    Compel: You take risks for them, or put them first.]

#h(20pt)#emph[Torn Between Two Worlds]

#pad(left: 40pt)[Power: Be heard by creatures of the night. \
    Compel: Neither world fully trusts you.]

#figure(
  [#table(
    columns: (7%, 18%, 75%),
    align: (auto,auto,auto,),
    table.header([Tier], [Ability], [Effect],),
    table.hline(),
    [1], [#strong[Beloved];], [#ability(
      trigger: [You take this ability.],
      cost: [No additional cost.],
      benefit: [Create your beloved with the GM: a creature of the night with 2 power tags and 1 weakness. They won't harm you directly. Once per session, they give you information or help.],
      limit: [They have no separate Disposition track, injury trade or additional scripted turn.],
    )],
    [2a], [#strong[Speak for Them];], [#ability(
      trigger: [An Argument or Negotiation conflict with creatures of the night begins.],
      cost: [No additional cost.],
      benefit: [Your side's starting Disposition is #strong[+2];.],
      limit: [A setup modifier. Changing conflict type within the same struggle doesn't reapply it.],
    )],
    [2b], [#strong[For Their Sake];], [#ability(
      trigger: [Your beloved is threatened, and you roll to protect them.],
      cost: [No additional cost.],
      benefit: [Gain a free bonus die on your next roll.],
      limit: [The die counts toward the +2 cap. It grants no additional action.],
    )],
    [3a], [#strong[Bridge Between Worlds];], [#ability(
      trigger: [Humans and creatures of the night face a standoff.],
      cost: [#strong[2 Power];.],
      benefit: [Create the Truth #emph["Truce for the Night"]: neither side attacks unless the other breaks it.],
      limit: [Once per session. It lasts one night.],
    )],
    [3b], [#strong[★ Love Over Death];], [#ability(
      trigger: [You or your beloved would take an imposed consequence meant for the other. Declare this before it is applied.],
      cost: [The GM gains 2 Woe.],
      benefit: [Take the consequence in their place, and #strong[ignore it entirely];.],
      limit: [Once per session. It can't undo resolved effects. It can't redirect or cancel shared Disposition loss, injury-trade payments, running-dry statuses, agreed concession costs or other accepted payments.],
    )],
  )]
  , kind: table
  )
