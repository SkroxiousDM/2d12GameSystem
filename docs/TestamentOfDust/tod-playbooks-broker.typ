#import "tod-common.typ" : *
== 4. Broker
#playbook-art-side("04-broker.jpg", "Broker playbook character art", dir: "art/playbooks/")[
#quote(block: true)[
Contracts, rumours, debts, and deals. You find the work, set the price, and make sure the client pays.
]

#figure(
  [#table(
    columns: (25%, 75%),
    align: (auto,auto,),
    [#strong[Base pools (Sōm / Mēt / Psy / Pne)];], [7 / 9 / 9 / 11],
    [#strong[Edge];], [Pneuma 2, plus 1 in Psychē or Mētis],
    [#strong[Anchor skill];], [Persuade],
    [#strong[Suggested skills];], [+4 Persuade · +3 Empathy, Deceive · +2 Notice, Old Lore, Will · +1 Investigate, Shoot, Ride, Intimidate],
    [#strong[XP trigger];], [Address a challenge with charm, lies, or bargaining],
  )]
  , kind: table
  )

#strong[Playbook tags (choose 2 of 6):]

#emph[Silver Tongue]

#pad(left: 20pt)[Power: Charm a mark, smooth a quarrel or talk past a guard. \
    Compel: Your words promise more than you can deliver.]

#emph[I Know Every Saloon on the Frontier]

#pad(left: 20pt)[Power: Find the right table, the right rumour or the person who owes a favour. \
    Compel: An old debt or grudge turns up in the room.]

#emph[I Read a Bluff]

#pad(left: 20pt)[Power: Spot a lie, a tell or a hidden hand. \
    Compel: You call a bluff that was honest.]

#emph[Owed Many Favours]

#pad(left: 20pt)[Power: Call in a debt, borrow a horse or get a door opened. \
    Compel: Someone calls one in on you.]

#emph[Dressed Like Money]

#pad(left: 20pt)[Power: Be taken for a person of means, or be let in on appearance. \
    Compel: Appearances draw thieves, or raise the price.]

#emph[I Speak the Households' Tongue]

#pad(left: 20pt)[Power: Understand a vampire household's etiquette and formal speech. \
    Compel: The households treat you as one of theirs, and the Frontier notices.]
]

=== 4.1 Special Abilities
Use the Interlocutor's special abilities (Generic Playbooks §6.1): Silver Tongue, Read the Room, Network, Smooth Recovery, Many Faces, ★ Inspire, ★ Crowd Work and the ◆ Word Is Law capstone. #strong[Contract Lawyer] replaces Command. Veteran abilities, ★ costs and the ability limits in Generic Playbooks §1.2 apply as normal.

#figure(
  [#table(
    columns: (5%, 20%, 75%),
    align: (auto,auto,auto,),
    table.header([\#], [Ability], [Effect],),
    table.hline(),
    [6], [#strong[Contract Lawyer];], [#ability(
      trigger: [You complete a negotiation over a contract fee (Frontier Rules §10.1).],
      cost: [No additional cost.],
      benefit: [Raise the fee one step on the wealth ladder (Frontier Rules §8.2).],
      limit: [Once per completed negotiation. A client who breaks the deal gains the weakness tag #emph[broke their word to \[name\]].],
    )],
  )]
  , kind: table
  )

#pagebreak()
=== 4.2 Starting Equipment
#strong[Signature item (choose 1)]

#figure(
  [#table(
    columns: (11%, 89%),
    align: (auto,auto,),
    table.header([Option], [Item],),
    table.hline(),
    [#strong[A];], [#strong[Ledger of debts] (1) --- #emph[everyone owes somebody];; #emph[+1 Maneuver] in Negotiation],
    [#strong[B];], [#strong[Derringer and a marked deck] (0) --- #emph[sidearm];, #emph[+1 Feint];],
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
    [1], [Fine travel clothes --- #emph[dressed for any company];],
    [1], [Bottle of good brandy --- #emph[+1] to Persuade when shared],
    [1], [Letter of credit --- counts as #emph[a fat purse] once per mission],
    [1], [Forged papers and seals --- #emph[+1 Feint] in Argument or Negotiation],
    [1], [Revolver --- #emph[+1 Attack] (range)],
    [0], [Covered wagon and team (vehicle)],
  )]
  , kind: table
  )

#strong[Always carried (0):] pocket watch, calling cards, a vampire's old signet ring you shouldn't have.

=== 4.3 BIG Examples
- #strong[Belief:] "Everything on the Frontier has a price, even mercy." / "A Hunter without a broker is a corpse that works for free."
- #strong[Goal:] "Get the village to pay double before we ride out." / "Find out who really posted this bounty."
- #strong[Instinct:] "Always get half up front." / "Never sit with my back to the saloon doors."

#strong[Relationships:] Ally --- a mayor who trusts you, a saloon owner who passes on rumours, a Hunter you've represented for years. Rival --- a rival broker in the city, a vampire's agent who outbids you, a client you cheated.
