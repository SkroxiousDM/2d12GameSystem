#import "common.typ": *

// =====================================================================
//  CHAPTER — OPTIONAL MODULES
// =====================================================================
#chapter("Optional Modules", [Nine drop-in modules for longer campaigns: one-use cyphers and dangerous artifacts, the grinding cost of travel and hardship, a sandbox where the world itself is written in Truths, downtime, factions, investigation, spellcraft, true names and an oracle for unsettled facts.], epigraph: [Use any, all, or none. A setting book may recommend some.])

#columns(2, gutter: 6mm)[
== Combining Modules
Choose the modules the campaign needs. Use an explicit replacement instead of running both versions of the same procedure:

- #strong[Downtime (D)] replaces Module B.4's Players' Turn procedure. Core field rests and Module B's Grind-condition recovery remain separate (D.1).
- #strong[Factions (E)] replaces Module C.5's basic faction action procedure. Its starting-cluster procedure E.1A replaces C.8; retain the rest of Module C.
- #strong[Downtime with Factions] uses one World Turn per stay, after endeavours resolve (D.8, E.10). A
#colbreak()
longer stay does not create extra World Turns or faster Strain recovery.
- #strong[Inquiry (F)] adds clue and Insight procedures to Inquiry scenes. It doesn't replace conflicts, and relabelling a scene doesn't reset one.
- #strong[Spellcraft (G)] replaces the Arcana Adept's Domain (G.1). Tech Adepts and other casters keep their own rules.
- #strong[True Names (H)] needs Spellcraft (G). Guessing and commanding are Name spells, and Exposure is defined only in H.4. With Inquiry (F), a Word is an Insight choice (H.2).
- #strong[Oracle (I)] stands alone and replaces nothing. It settles unsettled yes/no facts only; Inquiry's clues, Discover and divination spells keep returning true answers, and Factions keep their own Standing and clocks (I.1).

Module rules override core rules only where they say so: the Grind's 2-Woe tick isn't the danger-clock rate, and a cypher's no-roll use isn't an extra scripted turn. Pools, statuses, Disposition, project clocks and faction Qualities stay separate unless a rule links them.

Anything a module doesn't cover is an open ruling, not permission to add effects, costs or resets. Each module lists its own.

#strong[Sources.] Module A adapts the Cypher System; B, Mouse Guard; C, 2d20; D, Torchbearer and Imperium Maledictum. G, #emph[Witchery]. H adapts "True Names in Elf Games" by W. F. Smith (Prismatic Wasteland). I adapts the Consult the Bones oracle from #emph[Tales of Argosa] (Pickpocket Press) and the yes/no oracle ladder of #emph[Witches of the Wenderweald] (Odinson Games). C.8 and E.1A adapt Long Knives from #emph[Situations for Tabletop Roleplaying].
]

#include "chapter-3-module-a-cyphers-and-artifacts.typ"

#include "chapter-3-module-b-the-grind-and-travel.typ"

#include "chapter-3-module-c-truth-driven-sandbox.typ"

#include "chapter-3-module-d-downtime.typ"

#include "chapter-3-module-e-factions.typ"

#include "chapter-3-module-f-inquiry-and-revelation.typ"

#include "chapter-3-module-g-spellcraft.typ"

#include "chapter-3-module-h-true-names.typ"

#include "chapter-3-module-i-oracle.typ"
