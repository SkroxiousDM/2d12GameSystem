#import "tod-common.typ" : *
== 8. Cyborg Hunter
#playbook-art-side("08-cyborg-hunter.jpg", "Cyborg Hunter playbook character art", dir: "art/playbooks/")[
#quote(block: true)[
Torn apart by a vampire or a monster, and put back together with steel, wire, and salvaged old-world parts. You're stronger than you were, and less human every year.
]

#figure(
  [#table(
    columns: (24%, 76%),
    align: (auto,auto,),
    [#strong[Base pools (Sōm / Mēt / Psy / Pne)];], [12 / 9 / 9 / 6],
    [#strong[Edge];], [Sōma 1, Psychē 1, plus 1 in Sōma or Mētis],
    [#strong[Anchor skill];], [Shoot or Fight],
    [#strong[Suggested skills];], [+4 Shoot · +3 Fight, Science · +2 Endure, Notice, Intimidate · +1 Athletics, Ride, Investigate, Medicine],
    [#strong[XP trigger];], [Address a challenge with your implants or overwhelming firepower],
  )]
  , kind: table
  )

#strong[Playbook tags (choose 2 of 6):]

#emph[Steel Where Bone Used to Be]

#pad(left: 20pt)[Power: Take a blow, grip a rail or crush a hold with metal limbs. \
    Compel: Your weight sinks you, or magnets and heat find you.]

#emph[I Don't Feel Pain]

#pad(left: 20pt)[Power: Keep working through injury and ignore a wound's warning. \
    Compel: You miss an injury you should have treated.]

#emph[Ex-Militia Soldier]

#pad(left: 20pt)[Power: Read a line of fire, drill a squad or recognise a muster's tricks. \
    Compel: Your old unit, or its enemies, remember you.]

#emph[Targeting Never Misses]

#pad(left: 20pt)[Power: Line up a shot, track movement or judge range. \
    Compel: You trust the lock-on over a plain look at the target.]

#emph[I Know Old-World Machines]

#pad(left: 20pt)[Power: Read a panel, recognise a design or coax a system awake. \
    Compel: A machine you woke wakes the things guarding it.]

#emph[Built to Hunt]

#pad(left: 20pt)[Power: Track prey by heat and heartbeat, or wait without tiring. \
    Compel: You treat people as prey, and they notice.]
]

=== 8.1 Core Feature --- Implants (free)
Choose #strong[2 Implants];. Each is a power tag that ignores load, plus a rule.

#figure(
  [#table(
    columns: (14%, 15%, 71%),
    align: (auto,auto,auto,),
    table.header([Implant], [Tag], [Rule],),
    table.hline(),
    [#strong[Arm cannon];], [#emph[built-in gun];], [#emph[+1 Attack] (range); can't be disarmed],
    [#strong[Blade arm];], [#emph[built-in blade];], [#emph[+1 Attack];; #emph[heavy enough to behead];: a killing method (Frontier Rules §8.1)],
    [#strong[Armour plating];], [#emph[plated];], [#emph[Armour 1];; stacks with worn light armour],
    [#strong[Targeting eye];], [#emph[locks on];], [Once per scene, free bonus die on a Shoot roll],
    [#strong[Booster legs];], [#emph[jumps and sprints];], [#emph[+1 Maneuver] in Fights and Chases on foot],
    [#strong[Sensor array];], [#emph[hears heartbeats];], [Notice heat and heartbeats through walls; a starving vampire's heart beats slow and strange],
    [#strong[Grapple arm];], [#emph[reaches and grabs];], [Pull, climb, or seize at 10 m],
    [#strong[Synthetic lungs];], [#emph[breathes anything];], [Immune to gas, smoke, and drowning for a scene],
    [#strong[Pain dampener];], [#emph[numb to it];], [Ignore penalties from tier-1 and tier-2 physical statuses],
    [#strong[Cortex chip];], [#emph[data in my head];], [Once per scene, free Discover with Old Lore or Science],
  )]
  , kind: table
  )

#strong[Glitches:] whenever an implant roll produces a complication, including a Critical Failure or an independent Risk-die complication, it also causes #emph[glitched −2] (−2 on rolls with your implants), in addition to that complication. Science (Restore) or a short rest with tools clears it. Old-world works that disrupt machines (an EMP, an estate's defences) can inflict #emph[glitched] as an Attack. This explicit glitch consequence still applies in conflicts; an ordinary conflict Attack does not inflict a status merely because an implant narrates it.

=== 8.2 Special Abilities
#figure(
  [#table(
    columns: (5%, 20%, 75%),
    align: (auto,auto,auto,),
    table.header([\#], [Ability], [Effect],),
    table.hline(),
    [1], [#strong[Extra Implant];], [#ability(
      trigger: [You take this ability.],
      cost: [No additional cost beyond the Refresh cost of taking it.],
      benefit: [Gain one more Implant.],
      limit: [You can take this ability up to twice.],
    )],
    [2], [#strong[Self-Repair];], [#ability(
      trigger: [You use Science on yourself to Restore, or you take a short rest.],
      cost: [No additional cost.],
      benefit: [You can Restore your physical statuses and #emph[glitched] with Science. Once per scene, a short rest also restores 2 Sōma.],
      limit: [Core treatment limits apply (Core Rules §6.6). Pool recovery and status healing are separate; neither restores shared Disposition, refreshes an injury trade or erases a Scar.],
    )],
    [3], [#strong[Overclock];], [#ability(
      trigger: [You use Effort for Power on a roll with an implant.],
      cost: [The normal Effort cost, and take #emph[glitched −1] as an accepted payment.],
      benefit: [Gain #strong[+2 Power] instead of +1.],
      limit: [Once per roll. Armour, Resistance, prevention, redirection and incidental clearing benefits can't reduce or cancel the payment. Once recorded, it can be repaired normally.],
    )],
    [4], [#strong[Little Blood Left];], [#ability(
      trigger: [You'd gain #emph[Bled] from imposed blood loss, or the #emph[Hungry & Thirsty] hardship (Module B) would apply.],
      cost: [No additional cost.],
      benefit: [#emph[Bled] gains #strong[1 fewer tier] on you. You ignore #emph[Hungry & Thirsty].],
      limit: [The reduction applies to imposed blood loss, not #emph[Bled] accepted as payment for a benefit.],
    )],
    [5], [#strong[Heavy Ordnance];], [#ability(
      trigger: [You Shoot at a group or minions.],
      cost: [No additional cost for the Extra Feat.],
      benefit: [Gain #strong[one free Extra Feat].],
      limit: [One free Extra Feat per roll. Free waives the Power cost; it grants no additional scripted action and doesn't bypass the declared stakes.],
    )],
    [6], [#strong[Machine Tongue];], [#ability(
      trigger: [You use Science to command, disable or read guardian machines or estate systems, or you enter a vampire estate.],
      cost: [No additional cost.],
      benefit: [Those Science rolls are one Difficulty step easier. On entering a vampire estate, ask a free Discover.],
      limit: [The free Discover is once per estate.],
    )],
    [7], [#strong[★ Combat Mode];], [#ability(
      trigger: [You switch to combat mode.],
      cost: [While it lasts, Pneuma Effort costs +1 and you can't use Empathy.],
      benefit: [Gain a free #strong[+1 bonus die] on Shoot, Fight and Athletics for the rest of the scene.],
      limit: [Once per scene. The bonus die counts toward the bonus-dice cap.],
    )],
    [8], [#strong[★ Rebuilt Again];], [#ability(
      trigger: [You're Taken Out by physical harm.],
      cost: [You take #emph[glitched −3].],
      benefit: [You get back up at the end of the scene with that status at tier 3.],
      limit: [Once per session. Returning doesn't reverse a settled conflict outcome, restore shared Disposition or erase a Scar.],
    )],
    [◆], [#strong[More Machine Than Man];], [#ability(
      trigger: [You Resist physical harm.],
      cost: [Gain a Pneuma Scar (#emph[more machine than man]) when you take this capstone.],
      benefit: [Reduce the harm by #strong[2 extra tiers], as heavy armour does, without the Mētis Effort penalty.],
      limit: [It doesn't stack with #emph[Armour plating] or worn armour: use the highest. It never reduces Disposition loss or a protected payment (Generic Playbooks §2.3). Science, an EMP or similar harm that disrupts machines ignores it.],
    )],
  )]
  , kind: table
  )

=== 8.3 Starting Equipment
#strong[Signature item (choose 1)]

#figure(
  [#table(
    columns: (11%, 89%),
    align: (auto,auto,),
    table.header([Option], [Item],),
    table.hline(),
    [#strong[A];], [#strong[Stake launcher] (2) --- #emph[+1 Attack] (range), #emph[fires stakes];: can create #emph[staked] at range (Frontier Rules §8.1)],
    [#strong[B];], [#strong[Old-world laser rifle] (2) --- #emph[+1 Attack] (range), #emph[burns through armour];, #emph[Escalation];, depletion 1 in d12 (power cell)],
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
    [1], [Ballistic coat (light armour)],
    [1], [Spare power cells --- recharge one depleted weapon or implant],
    [1], [Tool roll and implant spares --- #emph[+1] on Self-Repair and Science on yourself],
    [1], [Flash grenades ×2 --- #emph[+1 Maneuver];; create #emph[false dawn 1] for one exchange (2 Power; Frontier Rules §13)],
    [1], [Combat knife --- #emph[+1 Attack];],
    [1], [Oil, solder, and painkillers],
  )]
  , kind: table
  )

#strong[Always carried (0):] steel neck guard (built in), a photo of who you were.

=== 8.4 BIG Examples
- #strong[Belief:] "Whatever's left of me is still human." / "The vampire who did this will die by what it made me."
- #strong[Goal:] "Find a power cell before the arm runs dry." / "Get inside the estate's machine room."
- #strong[Instinct:] "Always scan the room for heartbeats." / "Never let anyone see the wiring."

#strong[Relationships:] Ally --- the doctor who rebuilt you, a scavenger who finds you parts, a Hunter who knew you before. Rival --- another cyborg with better parts, the vampire who tore you apart, a city agent who wants their property back.

