#import "tod-common.typ" : *
== 3. Frontier Doctor
#playbook-art-side("03-frontier-doctor.jpg", "Frontier Doctor playbook character art", dir: "art/playbooks/")[
#quote(block: true)[
The only doctor for a hundred kilometres. You sew up Hunters, deliver babies, and know more about blood than anyone wants to.
]

#figure(
  [#table(
    columns: (25%, 75%),
    align: (auto,auto,),
    [#strong[Base pools (Sōm / Mēt / Psy / Pne)];], [7 / 8 / 13 / 8],
    [#strong[Edge];], [Psychē 2, plus 1 in Pneuma or Mētis],
    [#strong[Anchor skill];], [Medicine or Old Lore],
    [#strong[Suggested skills];], [+4 Medicine · +3 Old Lore, Investigate · +2 Notice, Science, Empathy · +1 Will, Shoot, Ride, Persuade],
    [#strong[XP trigger];], [Address a challenge with knowledge, insight, or healing],
  )]
  , kind: table
  )

#strong[Playbook tags (choose 2 of 6):]

#emph[Steady Surgeon's Hands]

#pad(left: 20pt)[Power: Operate, suture or work finely under pressure. \
    Compel: You stay at a patient's side when the whole group needs to move.]

#emph[I've Seen Every Wound There Is]

#pad(left: 20pt)[Power: Judge how bad an injury is, or what caused it. \
    Compel: You call a strange wound ordinary and miss what's new.]

#emph[I Read the Old Books]

#pad(left: 20pt)[Power: Recall remedies, folklore or an old-world treatise. \
    Compel: You trust a book over the patient in front of you.]

#emph[The Village Trusts Me]

#pad(left: 20pt)[Power: Calm a frightened crowd, win a patient's consent or be let in. \
    Compel: The village brings you every problem, or expects you to take its side.]

#emph[I Know Blood]

#pad(left: 20pt)[Power: Read a bite, a transfusion's risk or what a sample has been through. \
    Compel: Your knowledge draws the attention of the bled, or of the Kept.]

#emph[Calm in a Crisis]

#pad(left: 20pt)[Power: Keep your head in a mass casualty, an ambush or at a deathbed. \
    Compel: Your calm reads as coldness to the grieving.]
]

=== 3.1 Special Abilities
Use the Savant's special abilities (Generic Playbooks §5.1): Encyclopedic, Analyze, Field Medic, Steady Mind, Briefing and ★ I Planned for This. Three setting abilities replace three generic ones: #strong[Treat the Bled] replaces Decipher, #strong[★ Serum] replaces ★ Connect the Dots, and #strong[The Blood Bank] replaces the Master of the Field capstone. Veteran abilities, ★ costs and the ability limits in Generic Playbooks §1.2 apply as normal.

#figure(
  [#table(
    columns: (5%, 20%, 75%),
    align: (auto,auto,auto,),
    table.header([\#], [Ability], [Effect],),
    table.hline(),
    [5], [#strong[Treat the Bled];], [#strong[Trigger:] You make a Medicine roll to stabilise a character Dying from #emph[Bled], or you give a transfusion (Frontier Rules §6). \
      #strong[Cost:] No additional cost. \
      #strong[Benefit:] The stabilising roll is against Standard 15 instead of Hard 18. You can give a transfusion without a kit. \
      #strong[Limit:] #emph[Bled] only. A willing donor is still needed, and other treatment limits apply (Core Rules §6.6, §6.7).],
    [7], [#strong[★ Serum];], [#strong[Trigger:] In downtime, you work from a sample of a specific vampire's blood to upgrade one of its weakness tags (Frontier Rules §8.1). \
      #strong[Cost:] The 8-segment downtime clock. \
      #strong[Benefit:] Each successful roll on that clock advances it 1 extra segment. When it fills, the weakness tag becomes a killing method. \
      #strong[Limit:] Once per vampire. It doesn't replace the finishing roll or the lethal-stakes announcement.],
    [◆], [#strong[The Blood Bank];], [#strong[Trigger:] You oversee a transfusion for a patient (Frontier Rules §6). \
      #strong[Cost:] No additional cost. \
      #strong[Benefit:] Once per patient per scene, the transfusion needs no roll and removes up to #strong[3 #emph[Bled] tiers]. It's a fixed result: it generates no Power and can't buy Effects. Once per session, you can supply half a litre of blood to anyone who needs it. The first time you do, record the Region Truth #emph[“The doctor keeps blood”]; vampire households will send for you, or send against you. \
      #strong[Limit:] A willing donor still takes #emph[Bled] 1. A suitable transfusion is definitive care at #emph[Bled] 6 (Core Rules §6.7): clear the Dying clock when #emph[Bled] falls below 6 and its immediate lethal cause has ended. It doesn't restore pools, remove Scars or return a Taken Out patient to a conflict.],
  )]
  , kind: table
  )

#pagebreak()
=== 3.2 Starting Equipment
#strong[Signature item (choose 1)]

#figure(
  [#table(
    columns: (11%, 89%),
    align: (auto,auto,),
    table.header([Option], [Item],),
    table.hline(),
    [#strong[A];], [#strong[Doctor's bag] (1) --- #emph[surgeon's tools];; once per scene, a Restore removes +1 extra tier; this does not override lasting-injury treatment limits],
    [#strong[B];], [#strong[Old-world medical scanner] (1) --- once per scene, free Discover about one body's condition, poisons, or mutations. Depletion 1 in d12 (needs a new power cell)],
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
    [1], [Bandages, splints, and morphine],
    [1], [Transfusion kit --- needed for transfusion (Frontier Rules §6); gives a Medicine tag against #emph[Bled]],
    [1], [Revolver --- #emph[+1 Attack] (range)],
    [1], [Books of Old Lore --- #emph[the answer is in here somewhere] (Old Lore tag)],
    [1], [Microscope and sample case],
    [0], [Mule and medical wagon (vehicle)],
  )]
  , kind: table
  )

#strong[Always carried (0):] scalpel, spectacles, a small cross.

=== 3.3 BIG Examples
- #strong[Belief:] "Every life is worth saving, even a mutant's." / "Knowledge is the only thing the vampires can't take back."
- #strong[Goal:] "Keep the mayor's daughter below Bled-4 until the Hunter returns." / "Find out what the vampire is doing in its laboratory."
- #strong[Instinct:] "Always check the throat first." / "Never let a patient die alone."

#strong[Relationships:] Ally --- a patient who owes you their life, a city professor who writes back, a Hunter you've patched up too often. Rival --- a quack selling charms against the bite, a vampire physician whose notes you stole, a mayor who wants the bitten burned.

