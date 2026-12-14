#import "tod-common.typ" : *
// Frontier Rules, part 1 (§1-7). See docs/design/Rules Audit/simplicity-flow/tod-frontier-rules-pass-notes.md
#chapter("Frontier Rules", [The old world is buried beneath the present, but it has not fallen silent. This chapter covers the setting: Campaign Truths, day and night, vampires and the blood they need, the bled, dhampirs, how the afflicted die, old-world works, contracts and the long roads between towns. Everything else uses the core rulebook.], epigraph: [Every door in this valley opens for someone. Find out who, and you'll know who rules it.])

== 1. The Setting in Brief
The old world is buried beneath the present, but it has not fallen silent. Its roads, foundations and sealed rooms are everywhere; a few of its works still run. No one agrees on when it fell, and every claim to rule rests on a history that cannot all be true.

Across the #strong[Frontier] --- wherever law, knowledge and working infrastructure give out --- towns bargain with ancient households, physicians dispute the teachings of religious orders, and courts fight over succession, charters and the machines that keep people alive.

Among the living are #strong[vampires]: people who must take blood to live. They are few, long-lived, hard to kill and often indispensable. Their #strong[dhampir] children are rarer still. Players can be dhampirs (see the Focus #emph[Carries Her Mother's Blood]) but not full vampires.

== 2. Campaign Truths
Agree on these at session zero. The first five are the #strong[core Truths]. Replace or add to them from the optional list.

=== 2.1 Core Truths
#figure(
  [#table(
    columns: (5%, 22%, 73%),
    align: (auto,auto,auto,),
    table.header([\#], [Truth], [In play],),
    table.hline(),
    [1], [#strong[The Kept are few and indispensable]], [Vampires are rare. A single vampire is a campaign arc, not a random encounter --- and killing one rarely solves the problem it was part of.],
    [2], [#strong[Blood behind every bargain]], [Every vampire depends on a supply: a household, a levy or an exchange. The supply is politics.],
    [3], [#strong[The Frontier pays for answers and fears them]], [Towns hire investigators and Hunters because they must. They don't always want what's found.],
    [4], [#strong[The old world's works are disputed]], [Machines, miracles, curses and hauntings are argued over by physicians, priests and scholars. Science and Occult both apply (§3).],
    [5], [#strong[Dhampirs are rare, feared and coveted]], [Common folk fear them. Vampire households want them --- as heirs, keys or worse.],
  )]
  , kind: table
  )

=== 2.2 Optional Truths (d12)
#figure(
  [#table(
    columns: (6%, 94%),
    align: (auto,auto,),
    table.header([d12], [Truth],),
    table.hline(),
    [1], [#strong[A founder still lives] --- one of the oldest vampires in the region controls a bloodline whose doors open across half the region.],
    [2], [#strong[No one rules the whole Frontier] --- no higher power is coming to settle disputes.],
    [3], [#strong[Some vampires want to end it] --- certain vampires seek death, love, escape, or a cure that may not exist.],
    [4], [#strong[The machines still run] --- old-world works keep operating with no one in charge, defended by guardians nobody controls.],
    [5], [#strong[Old oaths bind the retainers] --- hereditary retainer clans serve vampire households for pay, loyalty or debt.],
    [6], [#strong[Hunters compete for bounties] --- rival crews race for every contract. Bounties go to whoever brings back the proof.],
    [7], [#strong[The weather is a weapon] --- old weather works still run in places and still fail.],
    [8], [#strong[The bled are suspected] --- local law says anyone fed on by a vampire must be examined, confined or exiled, in case they turn.],
    [9], [#strong[The old faith keeps the old rites] --- the rites are older than anyone can explain, and some of them work.],
    [10], [#strong[Mutants are people too] --- mutants live everywhere, and how they're treated is a frontier politics question.],
    [11], [#strong[The lights in the sky still move] --- something the old world left overhead is still watching.],
    [12], [#strong[The Hunters' Code] --- Hunters keep a code: never abandon a contract, never hunt another Hunter's quarry. Breaking it makes you a target.],
  )]
  , kind: table
  )
#pagebreak()
== 3. Skill List
The 20 generic skills are renamed or kept as follows. Default pools are unchanged.

#figure(
  [#table(
    columns: (25.74%, 23.76%, 27.72%, 22.77%),
    align: (auto,auto,auto,auto,),
    table.header([Sōma], [Mētis], [Psychē], [Pneuma],),
    table.hline(),
    [Athletics], [Shoot], [Notice], [Will],
    [Brawl], [Stealth], [Investigate], [Persuade],
    [Fight], [#strong[Ride] #emph[(was Drive/Pilot)]], [#strong[Old Lore] #emph[(was Lore)]], [Intimidate],
    [Endure], [Craft], [#strong[Science] #emph[(was Tech)]], [Empathy],
    [#strong[Frontier] #emph[(was Survival)]], [], [Medicine], [#strong[Occult] #emph[(was Arcana)]],
    [], [], [Deceive], [],
  )]
  , kind: table
  )

#figure(
  [#table(
    columns: (11%, 89%),
    align: (auto,auto,),
    table.header([Skill], [Covers in this setting],),
    table.hline(),
    [#strong[Ride]], [Horses, cyborg horses, wagons, hover-vehicles, land-ships, and riding through a chase.],
    [#strong[Frontier]], [Wilderness survival, desert and wasteland travel, tracking, mutant animals, weather, finding water.],
    [#strong[Old Lore]], [History, households and bloodlines, etiquette and succession law, charter-speech (§10.2), old-world ruins and records, the folklore of the afflicted.],
    [#strong[Science]], [Repairing, using and disabling machines, old and new; cyborg parts; old-world weapons and works.],
    [#strong[Occult]], [Rites, wards and religious practice; omens, relics and reliquaries; what people believe about the afflicted, and which customs they keep.],
    [#strong[Medicine]], [Surgery, poisons, mutations, blood loss and transfusion (§6).],
  )]
  , kind: table
  )

#strong[Guideline:] Science and Occult often overlap. Let the player choose which applies, then fix it for that device or effect for the rest of the scene.

== 4. Day and Night
Time of day is always a #strong[scene Truth]. Every scene has one.

#figure(
  [#table(
    columns: (9.09%, 90.91%),
    align: (auto,auto,),
    table.header([Time Truth], [Effect],),
    table.hline(),
    [#strong[Day]], [Direct sunlight harms vampires and dhampirs (#emph[Sun-Sick], §7.1). Most vampires keep indoors or underground, but a vampire in a shuttered room is as dangerous at noon as at midnight. Their retainers, guardians and machines are active.],
    [#strong[Dusk]], [One scene. Vampires come out.],
    [#strong[Night]], [Vampires and dhampirs see in the dark and ignore darkness Truths. The GM can use vampire Woe spends (§14).],
    [#strong[Dawn]], [One scene. A vampire in the open must reach shelter or face the sun. At the end of the scene, any vampire still in direct light gains #emph[Sun-Sick] at tier 2 at once.],
  )]
  , kind: table
  )

Heavy cloud lessens the harm (§7.1). Sunlight through a window does vampires little harm; no one agrees why.

=== 4.1 The Dawn Clock
When the party must survive until morning, the GM sets a #strong[Dawn clock] of 6 or 8 segments, as a core progress clock. When it fills, the scene becomes #strong[Dawn]. Dawn doesn't destroy a vampire; it forces a choice: withdraw, or fight on while the sun takes its toll.

== 5. Vampires
Build a vampire as a core adversary with the Vampire Kind below. Rank says how dangerous it is #strong[now], not how old it is.

=== 5.1 Rank and Vampire Kind
Rank sets Grit, ratings and Guard as for any adversary (Core Rules, Adversaries). A vampire adds the two setting values below. The starting Disposition bonus is added to its side's starting shared Disposition on top of Grit. Introduction Woe is added to the GM's Woe when the vampire is first introduced.

#figure(
  [#table(
    columns: (16%, 46%, 18%, 20%),
    align: (auto,auto,auto,auto,),
    table.header([Rank], [Examples], [Starting Disposition bonus], [Introduction Woe],),
    table.hline(),
    [#strong[Minor]], [A starving fugitive, a household's newest vampire, a vampire kept as a prisoner], [+0], [1],
    [#strong[Established]], [Head of a small household, a physician with a private clinic], [+2], [3],
    [#strong[Great]], [Head of a great house, a vampire whose bloodline opens a town's treatment works], [+4], [5],
    [#strong[Paramount]], [A founder whose bloodline controls a region (add a danger clock that can end the campaign)], [+6], [8],
  )]
  , kind: table
  )

=== 5.2 Hard to Kill
Vampires survive wounds that would kill anyone else.

- Wounds don't destroy a vampire. Its physical statuses follow Core Rules §6.3 and §6.4: at tier 6 it is Taken Out and records a Scar if it has them, but it isn't dead.
- #strong[Recovery needs blood.] A wounded vampire that rests a full day #strong[and] takes at least half a litre of blood recovers all physical statuses. Without blood, it recovers 1 tier per day.
- #strong[Wounds make it hungry.] Each time a vampire reaches tier 6 in a physical status, tick its Blood Debt clock (§5.4) by 1.
- #strong[Destroying a vampire.] Destruction is a finishing procedure (Core Rules §10.12): the winning side of a conflict earns the chance to attempt it. It needs established lethal stakes, announced before the roll, and a killing method (§8.1). Resistance, escape or interruption stay available where their rules permit (Core Rules §6.7). After the deciding volley and before compromise, the attacker makes one roll with a fitting skill against #strong[Standard 15 + the vampire's Guard]. On a success, the vampire is destroyed. On a failure, the vampire survives. The victory and compromise stand, and the attempt can't be repeated without changed circumstances (Core Rules §10.12). Any complication comes from the roll's own outcome, with core Woe buyoff (Core Rules §10.7).

=== 5.3 Vampire Traits
Each vampire has #strong[3--5 power tags] and #strong[at least 1 weakness tag], for example: #emph[the old hospital opens for me], #emph[a hundred donors], #emph[remembers the founding], #emph[faster than you can see]; and #emph[starving], #emph[the doors don't know me], #emph[obsessed with the past], #emph[proud beyond reason], #emph[believes the old stories]. Players can learn them with #strong[Discover]. Weakness tags can be compelled like any tag.

=== 5.4 Blood Debt
Track each vampire's hunger on a #strong[Blood Debt clock] of 6 segments: 1 segment per week since its last full feeding.

- #strong[0--1:] nothing shows. #strong[2--3:] pallor, irritability, an unusual interest in blood. #strong[4:] −1 on all its rolls; it takes risks to feed. #strong[5:] −2 on all its rolls; survival comes first.
- #strong[6:] a #strong[Husk] (§5.5).
- A full feeding clears the clock. A partial feeding stops it ticking that week. Animal blood counts for half.

=== 5.5 Husks
A starved vampire is found dried, light and rigid, like a corpse a century dead. It is unconscious and helpless. Fire destroys it at once, and any killing method destroys it without a roll. Waking one takes about three people's worth of blood, absorbed over hours or days. It wakes at Blood Debt 5.

=== 5.6 The Returned
Not everyone the Kept try to make becomes one of them. The making often fails and most who fail die. A few survive as the #strong[returned]: strong, fast-growing, often slow or strange in their thinking, rarely living past thirty. They don't need blood. Folk call them dhampirs, but dhampirs are born to vampire mothers. The returned are NPCs only. A PC who survives a failed making leaves player control.

== 6. The Bled
When a vampire feeds on someone, or anyone loses a great deal of blood, the victim gains the harmful physical status #emph[Bled]. Resist with #strong[Sōma] when the blood is taken, unless it is an accepted payment.

- A donation's worth is #emph[Bled −1]: pale and tired. A measured feeding inflicts #emph[Bled −1]. A hard feeding is an Attack. An ordinary Attack doesn't inflict Bled because its narration includes a bite; an effect must grant the status.
- Bled hinders physical activity using Sōma or Mētis, as for any harmful status. At tier 6 follow Core Rules §6.3 and §6.4. Bled alone doesn't start a Dying clock unless lethal stakes are established.
- #strong[Recovery.] Bled follows the core treatment rules (Core Rules §6.6), except that these intervals replace the core healing intervals. Once further blood loss has stopped, Bled −1 clears after a full night's safe rest with food and water. At tiers 2 to 5, appropriate care and a full day of safe rest with food and water remove one tier. At tier 6, definitive care comes first (Core Rules §6.7). Restoring pools doesn't remove Bled.
- #strong[Transfusion.] With a willing donor and a transfusion kit, a transfusion counts as definitive care for life-threatening Bled at tier 6 (Core Rules §6.7). Lower tiers use ordinary treatment (Core Rules §6.6) and the intervals above.
- #strong[Frontier law.] Where optional Truth 8 is in play, anyone known to be bled is examined, confined or exiled. Hiding the marks is a common compel.

== 7. Afflicted Blood: Sunlight Syndrome and the Thirst
These rules apply to vampires and dhampirs (#emph[Carries Her Mother's Blood]).

=== 7.1 Sunlight Syndrome
Under the #strong[Day] Truth, in direct sunlight, the afflicted gain the harmful physical status #strong[#emph[Sun-Sick]]:

#figure(
  [#table(
    columns: (50%, 25%, 25%),
    align: (auto,auto,auto,),
    table.header([Condition], [Dhampirs], [Vampires],),
    table.hline(),
    [Direct sun, at the start of each scene], [+1], [+2],
    [#emph[Merciless Sun] (deserts, harsh sun)], [+2], [+3],
    [Heavy overcast, per scene], [+0], [+1],
    [#emph[Sunlit] room or #emph[False Dawn] (§13), per exchange], [+1], [+1],
  )]
  , kind: table
  )

- Resist with #strong[Sōma] as normal. A wide hat, a dark cloak or partial shade is #strong[+1 Sōma Edge] for that Resist.
- While Sun-Sick is at tier 1 or higher, abilities that heal the afflicted (vampire recovery, #emph[Mother's Blood], #emph[Dhampir Regeneration]) don't work.
- A vampire at Sun-Sick 4 or higher also gains #emph[burning −1] each scene in the sun.
- #strong[Recovery.] A full scene in shade or darkness lowers Sun-Sick by 2 tiers. At night it clears.
- #strong[Tier 6.] Follow Core Rules §6.3 and §6.4. Removal from the sun stops further harm.
- #strong[Full-day exposure.] Leaving a vampire at Sun-Sick 5 or higher in direct sun for a full day is a killing method (§8.1).

=== 7.2 The Thirst
Dhampirs have a #strong[Thirst] status, tier 0--6. It doesn't penalise rolls until tier 3. A dhampir has no weekly need for blood; the Thirst rises only from what happens to them.

#figure(
  [#table(
    columns: (80%, 20%),
    align: (auto,auto,),
    table.header([Trigger], [Thirst],),
    table.hline(),
    [A scene with fresh blood spilled nearby (yours or someone else's)], [+1],
    [You're Taken Out, or a pool drops to 2 or less], [+1],
    [You use an ability marked #emph[Thirst] in its entry], [+1 (or as listed)],
    [The GM compels the Thirst and you accept (gain a Tychē Point)], [+1],
    [A full night of rest], [−1],
    [Animal blood (a scene, no roll)], [−1],
    [A cup or so of human blood (a scene, no roll)], [−2],
    [Half a litre or more of human blood at once], [Clear completely. If taken by force, gain a Pneuma Scar the first time (#emph[I've tasted it])],
  )]
  , kind: table
  )

#figure(
  [#table(
    columns: (14%, 86%),
    align: (auto,auto,),
    table.header([Thirst tier], [Effect],),
    table.hline(),
    [#strong[0--2]], [No effect.],
    [#strong[3--4]], [−1 on Pneuma rolls when blood is visible. Others notice you're hungry.],
    [#strong[5]], [In every scene with a bleeding human, Resist with Pneuma or move towards them.],
    [#strong[6]], [#strong[Blood Crisis]: choose to feed from the nearest source this scene, #strong[or] refuse, collapse (Taken Out) and gain a Pneuma Scar. A refused Blood Crisis starts no Dying clock unless lethal stakes are established (Core Rules §6.7). Either way, Thirst drops to 3 afterwards.],
  )]
  , kind: table
  )

Blood Crisis replaces the Taken Out and Scar results at tier 6 (Core Rules §6.3 and §6.4). Either Scar from the Thirst follows the core limit of one Scar per scene. Never feeding is a Belief, not a rule; the cost of refusing stays with the player.

#include "tod-setting-rules-8.typ"
#pagebreak()
#include "tod-setting-rules-15-design-notes.typ"
