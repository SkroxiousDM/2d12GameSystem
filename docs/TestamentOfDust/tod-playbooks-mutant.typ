#import "tod-common.typ" : *
== 7. Mutant
#playbook-art-side("07-mutant.jpg", "Mutant playbook character art", dir: "art/playbooks/")[
#quote(block: true)[
The old wars and the old world's experiments made your bloodline something more, or less, than human. You can fight, climb, hide, and endure like a monster, because you are one, as far as the villagers can tell.
]

#figure(
  [#table(
    columns: (25%, 75%),
    align: (auto,auto,),
    [#strong[Base pools (Sōm / Mēt / Psy / Pne)];], [11 / 11 / 6 / 8],
    [#strong[Edge];], [Sōma 1, Mētis 1, plus 1 in Sōma, Mētis, or Pneuma],
    [#strong[Anchor skill];], [Athletics or Stealth],
    [#strong[Suggested skills];], [+4 Athletics · +3 Brawl, Stealth · +2 Frontier, Endure, Intimidate · +1 Notice, Fight, Deceive, Will],
    [#strong[XP trigger];], [Address a challenge with your mutations or your monstrous nature],
  )]
  , kind: table
  )

#strong[Playbook tags (choose 2 of 6):]

#emph[Born in the Wastes]

#pad(left: 20pt)[Power: Find water, shelter and a safe trail in poisoned lands. \
    Compel: The wastes call you home when the party needs you elsewhere.]

#emph[Stronger Than I Look]

#pad(left: 20pt)[Power: Lift, break or hold what a person your size shouldn't. \
    Compel: You break something you needed whole.]

#emph[I Hide in Plain Sight]

#pad(left: 20pt)[Power: Pass as ordinary, wear a hood or fade into a crowd. \
    Compel: Someone sees through you at the worst moment.]

#emph[I Know the Monsters' Ways]

#pad(left: 20pt)[Power: Read a beast's habits, calm it or predict where it hunts. \
    Compel: A beast's kin recognise you, and expect something.]

#emph[I Survived the Experiments]

#pad(left: 20pt)[Power: Endure pain, drugs or cold you shouldn't survive. \
    Compel: The people who made you come looking.]

#emph[Proud of What I Am]

#pad(left: 20pt)[Power: Face a crowd without hiding, or stand firm before a vampire's contempt. \
    Compel: Your pride refuses a disguise or deal that would have helped.]
]

=== 7.1 Core Feature --- Mutations (free)
Choose #strong[2 Mutations];. Each is a power tag that ignores load, plus a rule. Every Mutation is visible unless you hide it (a hood, a cloak, a Deceive roll). When it's seen, #emph[Feared and Despised] applies to you (Frontier Rules §13).

#figure(
  [#table(
    columns: (25%, 20%, 55%),
    align: (auto,auto,auto,),
    table.header([Mutation], [Tag], [Rule],),
    table.hline(),
    [#strong[Claws and fangs];], [#emph[natural weapons];], [#emph[+1 Attack] in Fights; your Brawl counts as armed],
    [#strong[Hide or scales];], [#emph[thick hide];], [#emph[Armour 1];, stacks with no worn armour],
    [#strong[Chameleon skin];], [#emph[blends in];], [Once per scene, take a free bonus die on a Stealth roll in natural surroundings],
    [#strong[Wall-crawler];], [#emph[clings to anything];], [Climb any surface without a roll unless under attack],
    [#strong[Night eyes];], [#emph[sees in the dark];], [Ignore #emph[moonless] and darkness Truths],
    [#strong[Shadow-melder] (retainer clan)], [#emph[one with the shadows];], [Once per scene, move from one shadow to another you can see (no roll unless guarded)],
    [#strong[Venom];], [#emph[poisonous];], [Spend 1 Power on an Attack to add #emph[poisoned −1];, which rises by 1 each scene until treated],
    [#strong[Elastic body];], [#emph[stretches and squeezes];], [Reach 5 m; fit through any gap a hand can pass],
    [#strong[Burrower] (sand or soil)], [#emph[swims through earth];], [Move under sand or soft soil; #emph[+1 Maneuver] in desert Fights],
    [#strong[Regeneration];], [#emph[heals fast];], [A short rest restores #strong[2 + Edge] Sōma and lowers one physical status by 1. Pool recovery and status healing are separate; neither restores Disposition, refreshes an injury trade or erases a Scar.],
    [#strong[Mimic];], [#emph[voices and faces];], [Copy a voice you've heard, or reshape your face for a scene (#emph[+1 Feint];)],
    [#strong[Shapeshifter] (retainer clan)], [#emph[beast form];], [Turn into one animal (wolf, bat, panther) for a scene; you keep your pools and skills but can't use gear],
  )]
  , kind: table
  )

=== 7.2 Special Abilities
#figure(
  [#table(
    columns: (5%, 20%, 75%),
    align: (auto,auto,auto,),
    table.header([\#], [Ability], [Effect],),
    table.hline(),
    [1], [#strong[Further Mutation];], [#ability(
      trigger: [You take this ability.],
      cost: [No additional cost beyond the Refresh cost of taking it.],
      benefit: [Gain one more Mutation.],
      limit: [You can take this ability up to twice.],
    )],
    [2], [#strong[Old Oath];], [#ability(
      trigger: [You deal with retainer clans or household servants, who recognise your blood.],
      cost: [No additional cost.],
      benefit: [Persuade or Intimidate with them is one step easier, or ask a free Discover about their tricks.],
      limit: [Once per scene.],
    )],
    [3], [#strong[Toxic Blood];], [#ability(
      trigger: [Something bites or drinks from you.],
      cost: [No additional cost.],
      benefit: [It gains #emph[poisoned −2];. #emph[Bled] from feeding gains #strong[1 fewer tier] on you.],
      limit: [The reduction applies to imposed blood loss, not #emph[Bled] accepted as payment for a benefit.],
    )],
    [4], [#strong[Waste-Hardened];], [#ability(
      trigger: [A Module B hardship would come from radiation, poison or bad water.],
      cost: [No additional cost.],
      benefit: [Ignore #emph[Exposed] and #emph[Sick] from those sources.],
      limit: [Only those sources.],
    )],
    [5], [#strong[Monstrous Presence];], [#ability(
      trigger: [You use Intimidate Effort or Resistance, or you succeed on Intimidate against minions.],
      cost: [Pay the normal cost for Effort or Resistance. After succeeding against minions, spend 1 Weal for the second benefit.],
      benefit: [You may use #strong[Sōma] for Intimidate Effort and Resistance. After succeeding against minions, you may make them flee, surrender or freeze.],
      limit: [The second benefit applies only to minions and needs a successful Intimidate action. The response lasts until a meaningful change in circumstances ends it.],
    )],
    [6], [#strong[Hunter's Senses];], [#ability(
      trigger: [You're in a scene with people present; you can smell blood, fear and the afflicted.],
      cost: [No additional cost.],
      benefit: [Ask a free Discover: "Who here is not what they seem?"],
      limit: [Once per scene.],
    )],
    [7], [#strong[★ Full Transformation];], [#ability(
      trigger: [You release your monstrous form.],
      cost: [At scene end, take #emph[Weary] (Module B; without it, #emph[exhausted −2] until a night's rest) as an accepted payment: prevention, redirection, Resistance and incidental clearing benefits can't cancel it.],
      benefit: [Gain a free #strong[+1 bonus die] on Brawl, Athletics and Stealth for the rest of the scene. While transformed, your successful conflict Attacks remove #strong[1 additional Disposition] when applying ordinary Attack Disposition loss. When an Attack instead inflicts a harmful status, raise that status by #strong[1 tier]. If an explicit effect inflicts both, choose one component for this bonus, never both.],
      limit: [Once per scene. You can't speak or use gear, and any humans present treat you as a threat. The bonus adds no status to an ordinary conflict Attack, doesn't improve a finishing procedure and counts toward the bonus-dice cap.],
    )],
    [8], [#strong[★ Living Weapon];], [#ability(
      trigger: [You roll using the Mutation you chose when you took this ability.],
      cost: [No additional cost.],
      benefit: [That Mutation's tag can add up to #strong[+3] Tag Power, one above the usual +2 cap, and successful rolls using it gain #strong[+1 Power].],
      limit: [One Mutation only.],
    )],
    [◆], [#strong[The Clan Remembers];], [#ability(
      trigger: [Your people are a #strong[Region Truth] (#emph[“[name]'s clan watches the Frontier”]); you call on them.],
      cost: [No additional cost.],
      benefit: [The clan sends help: a minion group with 2 power tags, or a safe hiding place for the party.],
      limit: [Once per session. If the group fights independently, it is one participant in your side's script and continuous rotation, and one participant for area-effect Disposition bonuses. It has no separate Disposition track; its arrival grants no extra scripted action or retroactive setup Help, and its removal doesn't directly subtract shared Disposition.],
    )],
  )]
  , kind: table
  )

=== 7.3 Starting Equipment
#strong[Signature item (choose 1)]

#figure(
  [#table(
    columns: (11%, 89%),
    align: (auto,auto,),
    table.header([Option], [Item],),
    table.hline(),
    [#strong[A];], [#strong[Hooked chain] (1) --- #emph[+1 Attack];, #emph[+1 Maneuver];],
    [#strong[B];], [#strong[Hooded cloak and mask] (1) --- #emph[+1 Feint];, #emph[hides my mutation] (no #emph[feared and despised] while worn)],
  )]
  , kind: table
  )

#strong[Playbook kit (declare during play)]

#figure(
  [#table(
    columns: (9%, 91%),
    align: (auto,auto,),
    table.header([Load], [Item],),
    table.hline(),
    [1], [Hide armour (light armour)],
    [1], [Throwing knives --- #emph[+1 Attack] (range)],
    [1], [Bone charms from your clan],
    [1], [Water skin and dried meat (Supplies +1)],
    [1], [Climbing claws or digging tools],
    [1], [Bandages and salves for your kind],
  )]
  , kind: table
  )

#strong[Always carried (0):] a token from your clan, a scar from the experiments, a name nobody can pronounce.

=== 7.4 BIG Examples
- #strong[Belief:] "Humans and monsters are both just trying to live." / "I'll never serve the Kept again."
- #strong[Goal:] "Get the village to let me in the gate." / "Find out which estate made my bloodline."
- #strong[Instinct:] "Always hide the mutation before entering a town." / "Never run from a fight with a retainer."

#strong[Relationships:] Ally --- a human child who isn't scared of you, a clan elder, a doctor who treats you. Rival --- a retainer still sworn to a vampire household, a Hunter who hunts mutants for pay, a mayor who posted a bounty on you.

