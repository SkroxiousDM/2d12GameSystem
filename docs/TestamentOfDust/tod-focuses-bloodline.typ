#import "tod-common.typ" : *
== 3. Bloodline Focuses
=== 1. Carries Her Mother's Blood ◈
#quote(block: true)[
Dhampir. Born to one of the Kept, and carrying a little of what she is. Tougher than you should be, slower to age, never easy in the sun --- and worth more to certain people than you'd like.
]

- #strong[PC link:] "\[PC\] knows who my mother was. I've never asked how."
- #strong[Tags:]

#h(20pt)#emph[My Mother's Blood]

#pad(left: 40pt)[Power: Read afflicted blood, or work old-world doors and instruments tied to her line. \
    Compel: Someone recognises you, and the scene gains #emph[Feared and Despised], or a vampire household takes an interest in you.]

#h(20pt)#emph[Stronger Than I Look]

#pad(left: 40pt)[Power: Fight, lift or endure beyond your build, or see in the dark. \
    Compel: Your strength or your eyes give away what you are.]

#figure(
  [#table(
    columns: (7%, 18%, 75%),
    align: (auto,auto,auto,),
    table.header([Tier], [Ability], [Effect],),
    table.hline(),
    [1], [#strong[Mother's Blood];], [#ability(
      trigger: [You take a Second or Third rest out of direct sunlight.],
      cost: [No additional cost.],
      benefit: [Restore #strong[2 + Edge] Sōma. You also notice fresh blood anywhere in the scene, and tell afflicted blood from ordinary blood by scent or taste.],
      limit: [Pools only: it clears no statuses and restores no Disposition or Scars. While #emph[Hungry & Thirsty] applies, this restores nothing. You're subject to Sun-Sick and the Thirst (Frontier Rules §7).],
    )],
    [2a], [#strong[Dhampir Regeneration];], [#ability(
      trigger: [You have a physical status and aren't in direct sunlight.],
      cost: [Thirst +1, as an accepted payment.],
      benefit: [Lower one physical status by #strong[2 tiers], no roll.],
      limit: [Once per scene. It restores no pools or Disposition, refreshes no injury trade and erases no Scars. Prevention, redirection and incidental clearing can't cancel the payment.],
    )],
    [2b], [#strong[Read the Blood];], [#ability(
      trigger: [You touch or taste a blood sample.],
      cost: [Thirst +1.],
      benefit: [Learn whether it is afflicted, a dhampir's or ordinary, whether its owner was well fed or starving, and roughly when it was shed. With #strong[1 Power] from a Discover effect, also learn whether two afflicted samples share a bloodline.],
      limit: [One sample per use.],
    )],
    [3a], [#strong[Mother's Key];], [#ability(
      trigger: [You try to work an old-world system.],
      cost: [No additional cost.],
      benefit: [On a system of your mother's line, once per session make it open, start, stop or show its records, no roll. On systems of other lines, #emph[My Mother's Blood] gives a free bonus die.],
      limit: [The bonus die counts toward the +2 cap. The GM may spend #strong[2 Woe] to have the system note your visit somewhere someone will notice. It grants no extra turn and doesn't reverse resolved events.],
    )],
    [3b], [#strong[★ Awaken the Blood];], [#ability(
      trigger: [You let your mother's blood rise.],
      cost: [Thirst +2, as an accepted payment.],
      benefit: [Until the scene ends, gain #strong[+2 free bonus dice] on physical rolls. Your successful conflict Attacks remove #strong[1 additional Disposition], or, if an Attack inflicts a harmful status, raise that status by #strong[1 tier] (never both). Anyone who saw it treats you as one of the Kept.],
      limit: [Once per scene. The bonus dice count toward the cap. It adds no status to an ordinary Attack and doesn't improve finishing procedures. Prevention, redirection and incidental clearing can't cancel the payment.],
    )],
  )]
  , kind: table
  )

#strong[Table options for dhampirs (choose at session zero):] #strong[Rare blood] (recommended): only one PC in the party can take this Focus. #strong[Costly blood:] this Focus costs #strong[1 Refresh] at creation.

=== 2. Was Kept and Got Out ◈
#quote(block: true)[
You were a donor in a vampire household --- by birth, debt or choice. You got out. They remember you.
]

- #strong[PC link:] "\[PC\] got me out. I've never told them what it cost."
- #strong[Tags:]

#h(20pt)#emph[I Know How They Think]

#pad(left: 40pt)[Power: Judge a vampire's hunger or a household's customs and ranks, or move among retainers without notice. \
    Compel: You assume a household acts as the last one did.]

#h(20pt)#emph[They'll Want Me Back]

#pad(left: 40pt)[Power: Spot a retainer, collector or ledger-man closing in on you. \
    Compel: The household finds you, or calls in what you owe.]

#figure(
  [#table(
    columns: (7%, 18%, 75%),
    align: (auto,auto,auto,),
    table.header([Tier], [Ability], [Effect],),
    table.hline(),
    [1], [#strong[Household Ways];], [#ability(
      trigger: [You take imposed #emph[Bled].],
      cost: [No additional cost.],
      benefit: [#emph[Bled] gains #strong[1 fewer tier] on you.],
      limit: [Imposed blood loss only, not #emph[Bled] accepted as payment for a benefit.],
    )],
    [2a], [#strong[Old Ties];], [#ability(
      trigger: [You call on a retainer or donor still loyal to you.],
      cost: [No additional cost.],
      benefit: [Get one Discover answer or a small favour.],
      limit: [Once per session. The GM may spend 1 Woe to have the household find you the same way.],
    )],
    [2b], [#strong[One of Them, Almost];], [#ability(
      trigger: [You Deceive a retainer or donor to pass as one of their own.],
      cost: [No additional cost.],
      benefit: [The roll is #strong[two Difficulty steps easier] (−6).],
      limit: [Difficulty rolls only, never a versus test.],
    )],
    [3a], [#strong[Unbroken];], [#ability(
      trigger: [You Resist Presence, intimidation or fear from a vampire, with Pneuma.],
      cost: [The normal Resistance cost, reduced as below.],
      benefit: [Reduce the status by #strong[3 tiers]. The cost is 0 on a Resistance result of 5+.],
      limit: [Those sources only, and only with Pneuma.],
    )],
    [3b], [#strong[★ Turn the Bond];], [#ability(
      trigger: [A Duel of Wills against your former household begins.],
      cost: [No additional cost.],
      benefit: [Gain a free bonus die on every roll in that conflict. If you win, you also learn where the household keeps its blood.],
      limit: [Once per session. The bonus dice count toward the cap.],
    )],
  )]
  , kind: table
  )
