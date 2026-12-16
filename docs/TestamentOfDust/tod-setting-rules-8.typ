#import "tod-common.typ" : *
// Frontier Rules, part 2 (§8-14).

== 8. How the Afflicted Die, and Hunter's Gear
=== 8.1 Killing Methods and Folklore
A #strong[killing method] establishes how a vampire can be destroyed (§5.2). It doesn't make an ordinary Attack inflict a status. Use core tools: a lethal stake and a normal roll.

#figure(
  [#table(
    columns: (22%, 30%, 48%),
    align: (auto,auto,auto,),
    table.header([Method], [Effect], [Notes],),
    table.hline(),
    [#strong[Beheading]], [Killing method], [The blade must be able to cut through (#emph[heavy], #emph[fine], or sufficient strength).],
    [#strong[Fire]], [Killing method against a vampire at physical status tier 6; destroys a husk at once], [A burning house, a funeral pyre.],
    [#strong[Sunlight]], [Killing method after a full day of direct sun (§7.1)], [A vampire left in the open.],
    [#strong[Stake through the heart]], [Not a killing method. Gives the vampire the Truth #emph[staked]: it can't act or recover while the stake remains], [Create the Truth with a Maneuver for 3 Power: 2 for the Truth and +1 so it outlasts the scene (Core Rules §10.6 and §5). Finish it with beheading or fire, or bargain while it's helpless.],
    [#strong[Silver]], [Not a killing method. Wounds from #emph[silvered] weapons can't be recovered until the next full day], [An old custom. No one remembers why it works.],
    [#strong[Crosses, garlic, running water, invitations]], [No physical effect], [Folk practice. Some vampires believe in them anyway (below).],
  )]
  , kind: table
  )

#strong[Believers:] a vampire may carry the weakness tag #emph[believes the old stories], or a specific one (#emph[won't cross running water], #emph[can't bear the cross]). Against that vampire, the folk remedy works as a #strong[compel], not a law of nature. Any weakness tag can be upgraded to a killing method with 3 Power from Discover and Create effects, or a downtime clock of 8 segments.

=== 8.2 Currency and Wealth
The currency is the #strong[mark]. The 2d12 System doesn't track coins; use these story tags:

#figure(
  [#table(
    columns: (24%, 76%),
    align: (auto,auto,),
    table.header([Wealth tag], [Means],),
    table.hline(),
    [#emph[broke]], [Can't buy anything without a favour or a trade],
    [#emph[a few marks]], [A meal, a night at the inn, a box of bolts],
    [#emph[a fat purse]], [A horse, a gun, a doctor's fee],
    [#emph[a lord's bounty]], [A cyborg horse, an old-world weapon, a farm],
  )]
  , kind: table
  )

=== 8.3 Setting Gear
Generic weapons and gear use Generic Playbooks §2. These items are specific to the Frontier:

#figure(
  [#table(
    columns: (8%, 32%, 60%),
    align: (auto,auto,auto,),
    table.header([Load], [Item], [Tags],),
    table.hline(),
    [0], [Wooden stake], [#emph[stake] (see Staking, §8.1)],
    [1], [Silver-edged knife or blade], [#emph[silvered]],
    [1], [Charms: garlic bundle, cross, saint's medal], [#emph[steadies the nerves] (+1 Pneuma Edge against fear); works on #emph[believers] only (§8.1)],
    [1], [Steel neck guard], [#emph[Armour 1] against bites only],
    [1], [Crossbow and wooden bolts], [#emph[+1 Attack] (range), #emph[bolts are stakes]],
    [2], [Laser rifle (rare, old-world)], [#emph[+1 Attack] (range), #emph[burns through armour], #emph[Escalation]; depletion 1 in d12],
    [1], [Long cloak and wide hat], [+1 Sōma Edge when Resisting Sun-Sick],
    [1], [Signal mirrors], [By day, create #emph[Sunlit] in a room with an opening for one scene (2 Power)],
    [1], [True-light lamp (rare relic)], [Create #emph[False Dawn] for one exchange (2 Power); depletion 1 in d12],
    [1], [Transfusion kit], [Needed for transfusion (§6)],
    [0], [Cyborg horse (vehicle)], [#emph[tireless], #emph[fast as the wind]; not on foot missions],
  )]
  , kind: table
  )

#strong[Escalation (Core Rules §9.3).] Openly carrying an old-world weapon, or Hunter's tools where a vampire rules (#emph[Their Own House], §13), gives the GM +1 Woe once per item per scene. Declaring one of these actions gives the GM +1 Woe before any roll: waking an old-world work you don't understand; breaking into a sealed estate room; feeding, or showing afflicted blood, before witnesses.

== 9. Old-World Works
Old-world machines and relics use #strong[Module A --- Cyphers & Artifacts].

=== 9.1 Old-World Cyphers (d12)
#figure(
  [#table(
    columns: (6.06%, 17.17%, 8.08%, 68.69%),
    align: (auto,auto,auto,auto,),
    table.header([d12], [Cypher], [Tier], [Effect],),
    table.hline(),
    [1], [True-light capsule], [4], [Attack (#emph[Sun-Sick] +2) against one vampire; a killing method only against a husk],
    [2], [Blood ampoule], [3], [Restore 3 Sōma; a dhampir also loses 2 Thirst],
    [3], [Mist grenade], [4], [Create #emph[thick mist 2] for a scene],
    [4], [Gravity disc], [4], [Create #emph[Weightless] in a small area, or carry a heavy load as light],
    [5], [Mind-seal patch], [3], [Restore (fear); +1 Pneuma Edge to Resist intimidation and #emph[Presence] (§14)],
    [6], [Bloodline vial], [2], [Opens one door of a vampire's bloodline, or quiets one of its guardians for a scene],
    [7], [Holo-ghost], [3], [Create #emph[Decoy] for a scene],
    [8], [Electro-whip charge], [4], [Attack (#emph[stunned]), or +1 Attack in a conflict for one exchange],
    [9], [Healing gel], [3], [Restore (wounds) 3 tiers, divided as you like],
    [10], [Weather pill], [4], [Create a weather Truth for one scene],
    [11], [Sound blaster], [4], [Attack (#emph[deafened]), Disrupt one Occult effect],
    [12], [Unknown relic], [d6], [The player names a reasonable Effect; the GM sets the form and adds a quirk],
  )]
  , kind: table
  )

=== 9.2 Old-World Artifacts
#strong[The Order of the Last Guns] (working name) was an order of armed charter-enforcers in a neighbouring province, destroyed in a succession war. The Frontier sees only what it left behind: refugees, claimants and a few of its sidearms, which no one can make any more.

Old-world artifacts carry the standard quirk #strong[#emph[its owners will want it back]]: it can be compelled for Tychē Points, and the GM can spend 1 Woe to make its old owners, or their heirs, notice it.

#quote(block: true)[
#strong[★ Cybernetic Eye] --- #emph[Tags:] sees in the dark, sees heat. #emph[Ability:] once per scene, free Discover about anything in your line of sight. #emph[Depletion:] 1 in d12 (blind in that eye for a scene). #emph[Quirk:] its owners will want it back.

#strong[★ Order Sidearm] --- #emph[Tags:] old-world revolver, +1 Attack (range). #emph[Ability:] ignores #emph[Armour] on vampires. Worn openly, it is recognised on sight as the Order's and claims to speak for it: a free bonus die on Persuade and Intimidate with people who remember it. Carried openly, it also counts for Escalation (§8.3). Many fire only for someone registered in the Order's armoury log. #emph[Depletion:] 1 in d12. #emph[Quirk:] its owners will want it back, and so will every claimant.

#strong[Blood Locket] --- #emph[Tags:] holds a vampire's blood. #emph[Ability:] that bloodline's doors and guardians half-recognise you (+1 die). #emph[Depletion:] 1 in d12 (the blood spoils). #emph[Quirk:] the bloodline's records note every door you open.
]

=== 9.3 The Moving Lights
On a clear night, a few lights cross the sky faster than any star and never twinkle. They are old-world works, left overhead when the old world fell. Most are dead. A few still answer. They work under open sky only: roofs, earth, deep canyons, thick forest and storms cut them off. The Passenger can reach its bearer through them (#emph[Carries a Passenger]), and a mind sent abroad can ride them (#emph[Sends the Mind Abroad]). Anything sent through them may be heard by whoever is listening. Under optional Truth 11, something up there is also watching.

== 10. Bounties, Commissions and Contracts
Most sessions start with a contract, which is the party's shared #strong[Goal]. A contract is a #strong[Bounty] (a quarry), a #strong[Commission] (an investigation), an #strong[Escort] or a #strong[Recovery].

=== 10.1 Contract Sheet
#figure(
  [#table(
    columns: (16%, 84%),
    align: (auto,auto,),
    table.header([Element], [Example],),
    table.hline(),
    [#strong[Type]], [Bounty],
    [#strong[Client]], [The town council, on behalf of a farmer whose daughter was fed on],
    [#strong[Quarry]], [Lord Varn, a vampire (rank: Established)],
    [#strong[Proof required]], [His head, his blood ledger, or his signet ring],
    [#strong[Bounty]], [#emph[a lord's bounty] (a Great vampire: two)],
    [#strong[Deadline]], [Before the levy is collected (danger clock, 6 segments)],
    [#strong[Complication]], [Lord Varn insists he hasn't fed in five weeks --- and a rival Hunter crew has the same contract],
  )]
  , kind: table
  )

Haggle over the fee as a core Negotiation conflict (Core Rules §10.4). A Hunter's reputation is a power tag (#emph[the Hunter who burned the Roth estate]) or a weakness tag (#emph[took the money and ran]). Rival crews use the World Turn (Module E.10, or Module C.5 without Module E). A dhampir negotiating with humans faces the Condition #emph[feared and despised 2] (§13).

=== 10.2 Charter-Speech and Binding Instruments
Charters, testaments, compacts and levy agreements bind only if they are written or sworn in #strong[charter-speech]: an archaic legal and liturgical form of the language. Notaries, clergy and record clerks can compose it, and so can some of the Kept.

- #strong[Reading] an instrument in charter-speech is an Old Lore roll against Standard 15. #strong[Composing] one correctly is Old Lore against Hard 18, or Standard 15 with a tag such as #emph[fluent in the old pacts].
- #strong[Finding a flaw:] a Discover effect on an instrument can reveal an error. The flaw becomes a tag, for example #emph[the oath was sworn in the wrong form]. It is grounds to challenge the instrument, not a verdict. Settle the challenge by Negotiation or a Duel of Wills (§11).

=== 10.3 Ill Omens
A crow on the steeple, a stopped clock, a dog that won't cross the threshold. #strong[Once per contract], one player can declare an #strong[Ill Omen] and describe it. The GM gains #strong[2 Woe + 1 per PC] at once; at the end of the scene, #strong[every PC gains 1 Tychē Point] (within the cap, Core Rules §4.1). Reading an omen is an Occult roll. An omen is a warning, not a prophecy.

== 11. Setting Conflict Types
These add to the conflict types in Core Rules §10.4. All use the standard scripting, Disposition and compromise rules.

#figure(
  [#table(
    columns: (31.31%, 18.18%, 14.14%, 12.12%, 10.1%, 14.14%),
    align: (auto,auto,auto,auto,auto,auto,),
    table.header([Type], [Disposition], [Attack], [Defend], [Feint], [Maneuver],),
    table.hline(),
    [#strong[Hunt] (track a vampire or monster to its lair)], [Frontier or Investigate], [Investigate / Frontier], [Will / Endure], [Deceive], [Notice / Stealth],
    [#strong[Siege Until Dawn] (hold a town or camp until morning)], [Old Lore (tactics) or Craft], [Shoot / Fight], [Craft / Endure], [Deceive], [Notice],
    [#strong[Duel of Wills] (an interrogation, an audience, a stare-down with something old and patient)], [Will], [Intimidate / Persuade], [Will], [Deceive], [Empathy],
    [#strong[Estate Assault] (break into a household or old-world facility)], [Science or Stealth], [Science / Fight], [Endure / Athletics], [Stealth], [Old Lore],
    [#strong[Chase]], [Ride or Athletics], [Ride / Shoot], [Ride], [Stealth], [Frontier],
  )]
  , kind: table
  )

Run a Siege Until Dawn alongside the Dawn clock (§4.1). A Duel of Wills is pressure, fear and bargaining; there is no hypnosis.

== 12. The Frontier: Travel and Region Truths
Use #strong[Module B --- The Grind & Travel]. Most Grind clocks are #strong[6]; deserts and old-poisoned lands are #strong[4]. The Guide rolls #strong[Ride] or #strong[Frontier].

=== 12.1 Frontier Truth Generator (d12)
Use with Module C.3. Roll once per column or pick.

#figure(
  [#table(
    columns: (6.06%, 21.21%, 22.22%, 21.21%, 29.29%),
    align: (auto,auto,auto,auto,auto,),
    table.header([d12], [Terrain / Feature], [Atmosphere], [Hazard], [Secret],),
    table.hline(),
    [1], [Fortified farming town], [Sullen, watching faces], [Townsfolk with torches], [Someone in town is secretly feeding a vampire],
    [2], [Vampire estate on a crag], [Silent music at midnight], [Guardian machines], [The vampire wants to die],
    [3], [Endless desert], [Merciless sun], [Sand creatures under the dunes], [A buried old-world city],
    [4], [Ruined old-world city], [Wind through dead towers], [Radiation pockets], [An old-world weapon],
    [5], [Haunted forest], [Mist that never lifts], [Mutant beasts], [A retainer-clan camp],
    [6], [Trading post and saloon], [Whiskey and fear], [Rival Hunters], [A household's spy runs the bar],
    [7], [Swamp of failed experiments], [Wet, rotting heat], [Bioweapon remnants], [A creature that can speak],
    [8], [Abandoned treatment works], [Lights still on], [Automated defences], [Records of the original treatment, maybe],
    [9], [Dry riverbed and canyon], [Dust storms], [Bandits on cyborg horses], [A water source someone poisoned],
    [10], [Mountain pass], [Biting cold], [Avalanche], [A monk who remembers the founding],
    [11], [Weather-control tower], [Storms that come out of nowhere], [Lightning], [The tower still answers orders],
    [12], [Graveyard of Hunters], [Unnatural stillness], [A husk among the graves], [A famous Hunter didn't die here],
  )]
  , kind: table
  )

== 13. Scene Truths and Conditions
Pick 1--3 for each scene, in addition to the #strong[time Truth] (§4). A Truth changes no roll. An entry with a rating is a Situational Condition (Core Rules §5.2): add the highest relevant helpful rating to the roll and subtract the highest relevant harmful rating. Creating one costs 2 Power per rating.

#figure(
  [#table(
    columns: (24%, 76%),
    align: (auto,auto,),
    table.header([Entry], [Typical effect],),
    table.hline(),
    [#emph[Moonlit]], [Truth. Vampires and dhampirs see clearly. #emph[moonlit 2] hinders Stealth for everyone],
    [#emph[Moonless]], [Truth. Vampires and dhampirs ignore it. #emph[moonless 2] hinders Notice],
    [#emph[Merciless Sun]], [Truth. Sun-Sick gains rise (§7.1)],
    [#emph[Overcast]], [Truth. Sun-Sick +1 per scene for vampires; none for dhampirs],
    [#emph[Sunlit]], [Truth. Direct sun indoors (mirrors, a broken roof): Sun-Sick +1 per exchange],
    [#emph[Warded Village]], [Truth. The townsfolk believe they're safe. Believers (§8.1) won't cross without defying a compel. Everyone else faces #emph[armed and watching 2], which hinders Stealth],
    [#emph[Custom of Invitation]], [Truth. Entering a home uninvited breaks local custom: if seen, the scene gains #emph[hostile crowd 2]. Believers must defy a compel],
    [#emph[Their Own House]], [Truth. Inside a place that answers to the vampire's bloodline: its Woe spends cost 1 less (minimum 1)],
    [#emph[Frightened Villagers]], [Truth. Failures may start a mob. #emph[frightened villagers 2] hinders Persuade],
    [#emph[Feared and Despised]], [Truth for dhampirs and mutants. #emph[feared and despised 2] hinders all their social rolls with humans],
    [#emph[Coveted]], [Truth for a dhampir among a vampire household. #emph[coveted 2] helps their social rolls there, but every success puts them further in the household's debt],
    [#emph[Thick Mist]], [Truth. #emph[thick mist 2] hinders Shoot and Notice],
    [#emph[Guardian Machines]], [Truth. A danger clock of 4: when it fills, the guardians attack],
    [#emph[Blood on the Air]], [Truth. Thirst +1 for dhampirs; a vampire at Blood Debt 3 or higher must act on it or take −1],
    [#emph[False Dawn]], [Truth. True-light lamps: vampires gain Sun-Sick +1 per exchange and can't recover. #emph[false dawn 1] hinders all their rolls (one exchange or scene)],
    [#emph[Dust Storm]], [Truth. #emph[dust storm 2] hinders Ride, Shoot and Notice],
    [#emph[Hostile Crowd]], [Truth. Violence draws a mob. #emph[hostile crowd 2] hinders social rolls],
  )]
  , kind: table
  )

== 14. Woe Spends: Vampires
Use with Core Rules §9.2.

#figure(
  [#table(
    columns: (15%, 14%, 71%),
    align: (auto,auto,auto,),
    table.header([GM spend], [Cost], [Effect],),
    table.hline(),
    [#strong[Presence]], [1], [A PC facing the vampire takes #emph[shaken −2] (Resist with Pneuma). Start a Duel of Wills if it matters],
    [#strong[Summon the Household]], [1 per minion, 3 for a significant NPC], [A retainer, donor or dependant arrives and obeys: out of loyalty, debt, love or fear],
    [#strong[Uncanny Speed]], [1], [The vampire acts first or changes its scripted action for 1 Woe (instead of 3). Not at Blood Debt 4 or higher],
    [#strong[Blood Reserve]], [3], [Once per session, if blood is at hand, a vampire at physical status tier 6 feeds and recovers 2 tiers. It leaves evidence],
  )]
  , kind: table
  )
