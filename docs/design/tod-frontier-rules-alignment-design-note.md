# Testament of Dust: alignment with the core rulebook

Status: draft for review, 2026-12-13. Branch: `refactor/tod-frontier-rules-pass`. Issue: #88. Not built.

This note is open. The Frontier Rules pass is recorded below. Later passes (Descriptors, Playbooks, Focuses, Quick Reference) add their own sections.

It merges these notes, which are removed in the same pass: `tod-frontier-rules-pass-notes.md`, `tod-frontier-rules-citation-check.md`, `tod-frontier-rules-condition-conversion.md`, `tod-frontier-rules-queries-resolved.md` and `tod-frontier-rules-finishing-treatment-check.md` (all in `docs/design/Rules Audit/simplicity-flow/`).

## Purpose and benchmark

Align the setting book with the current core rulebook so it states only what the setting adds. Acheron is the benchmark for minimal setting-specific rules. Use core content wherever it covers the case, delete duplicated rules, and keep legitimate setting-specific skill renames. Design choices are settled one at a time with the maintainer.

## Frontier Rules pass

Scope: `docs/TestamentOfDust/tod-setting-rules.typ` and `tod-setting-rules-8.typ`. `tod-setting-rules-15-design-notes.typ` is untouched.

### Decisions

| Area | Decision | Basis |
|---|---|---|
| Special procedures | Killing strikes, staking and Bled special procedures are replaced with core tools. | Author ruling. |
| Skill renames (§3) | Kept: Ride, Old Lore, Science, Frontier, Occult. | Legitimate setting content. |
| Woe gains | Automatic Woe gains at dusk and night are deleted. | Author ruling. |
| Ill Omens | Kept. | Author ruling. |
| Vampire Woe spends | Reduced to Presence, Summon the Household, Uncanny Speed and Blood Reserve. | Author ruling; Acheron scale. |
| Vampire rank | Vampire Kind package: starting Disposition bonus +0, +2, +4, +6 and introduction Woe 1, 3, 5, 8 for Minor, Established, Great and Paramount. Grit, Guard and ratings come from the core adversary rules. | Core lets a setting supply Kind-specific values. |
| Destroying a vampire | A core finishing procedure (Core Rules §10.12). Lethal stakes are announced first, a killing method is needed, and one roll is made against Standard 15 + the vampire's Guard. Failure gives a setting-defined complication that Woe can buy off. | Core leaves the entry and the failure outcome to the setting. |
| Bled recovery | Setting intervals replace the core healing intervals for Bled only: tier 1 one night, tiers 2 to 5 one tier per day with care, tier 6 definitive care first (Core Rules §6.6, §6.7). | Author ruling (option b). |
| Transfusion | Definitive care for life-threatening tier-6 Bled, with a willing donor and a kit (Core Rules §6.7). The tier-lowering effect and the PLAYTEST sentence are cut. | Core definitive care. |
| *Staked* | A Truth created with a Maneuver for 3 Power: 2 for the Truth and +1 so it outlasts the scene. | Core Create price (Core Rules §5, §10.6). |
| Summon the Household | 1 Woe per minion, 3 Woe for a significant NPC. | Core reinforcement pricing (Core Rules §9.2). |
| Scene Truths | Numeric effects become Situational Conditions at rating 2 (Core Rules §5.2), except *false dawn* at 1. The *Mist grenade* creates *thick mist 2*. | Core Truths carry no modifier. Author ruling on ratings. |
| Mist grenade (§9.1) | Raised from Tier 3 to Tier 4 so it can pay for *thick mist 2*. | Module A.1: a cypher generates Power equal to its tier, and a rating-2 Condition costs 4 Power. Author ruling (option a). |
| Sound blaster (§9.1) | Raised from Tier 3 to Tier 4 so it can pay for Attack (*deafened*) and Disrupt. | Disrupt costs 3 Power (Core Rules §5) and a tier-1 status costs 1. Author ruling (option a). |
| Order Sidearm (§9.2) | Trimmed to two tags (*old-world revolver*, *+1 Attack (range)*). *Recognised on sight* and the armoury-log restriction moved into the Ability text. Escalation follows the §8.3 rule. | Module A.2 allows 1 to 2 tags per artifact. Author ruling (option a). |

### Removed as duplicates of core

Killing-strike Difficulty table and stacking reductions, failed-strike 2-Woe buy-off, staking procedure and restricted equivalence, Bled tier table and Dying and Scar special cases, Sun-Sick tier-5 cap and full-day exposure procedure, Pride compel, Negotiating the Fee, Reputation, Rival Hunters, conflict Special Rules, Dawn clock rules and generic gear.

### Scene Truths converted to Conditions

Core Rules §5.2 adds the highest relevant helpful rating and subtracts the highest relevant harmful rating. Creating a Condition costs 2 Power per rating. The old +1 step and one-step-easier effects were 3 points, so rating 2 is one point weaker.

| Old Truth | Old effect | Now |
|---|---|---|
| Moonlit | Stealth harder for everyone | *moonlit 2* (set by author) |
| Moonless | +1 step to Notice | *moonless 2* |
| Warded Village | +1 step to Stealth | *armed and watching 2*; the Truth keeps the believer text |
| Frightened Villagers | +1 step to Persuade | *frightened villagers 2* |
| Feared and Despised | +1 step to social rolls with humans | *feared and despised 2* |
| Coveted | Social rolls one step easier | *coveted 2*, helpful |
| Thick Mist | +1 step to Shoot and Notice | *thick mist 2* |
| Dust Storm | +1 step to Ride, Shoot and Notice | *dust storm 2* |
| Hostile Crowd | Social rolls harder | *hostile crowd 2* (set by author) |
| False Dawn | Vampires take −1 on all rolls | *false dawn 1*; the Sun-Sick gain stays |

Left as Truths because they change no roll: Custom of Invitation, Their Own House, Guardian Machines, Blood on the Air, Merciless Sun, Overcast and Sunlit. Sun-Sick gains come from §7.1, not from the Truth.

### Citations verified against `main`

Checked 2026-12-12 and 2026-12-13.

| Citation | Where used | Result |
|---|---|---|
| Core Rules §4.1 (Refresh, Tychē ceiling Refresh + 3) | Ill Omens §10.3 | Verified. |
| Core Rules §6.3 (tier 6 and Scars), §6.4 (Taken Out) | §5.2, §6, §7 | Verified. |
| Core Rules §6.6 (Treatment and Healing) | §6 | Verified. The earlier "§6, Recovery" was corrected. |
| Core Rules §6.7 (Dying, definitive care, immediate death) | §5.2, §6 | Verified. Definitive care applies to life-threatening tier-6 harm. Immediate death needs a danger announced before the roll. |
| Core Rules §9.2 (Woe spends) | §14 | Verified. Uncanny Speed's "1 Woe instead of 3" matches the core cost to change an unrevealed action. |
| Core Rules §9.3 (Escalation) | §8.3 | Corrected. Core gives +1 Woe once per item per scene for items carried openly, and +1 Woe before the roll for an Escalation action. |
| Core Rules §10.1, §10.4 (conflict types) | §10.1, §11 | Verified. Settings may add types; each needs a Disposition skill and a skill for every action. |
| Core Rules §10.12 (Defeat and Finishing Procedures) | §5.2 | Verified. Victory earns the chance to attempt a finishing procedure, resolved after the deciding volley and before compromise. |
| Core Rules §10.11 (Accepting Injury) | §5.2 | Verified. An accepted injury can't cancel a finishing procedure. |
| Core Rules §5 (Effects table) | §8.1, §9.1, §13 | Verified. Create is 2 Power for a Truth or 2 per rating for a Condition, +1 to ignore the end of the scene. Disrupt is 3 Power. |
| Module A (A.1 cyphers, A.2 artifacts) | §9 | Read. A cypher generates Power equal to its tier, in one budget. Artifacts have 1 to 2 tags. Three entries were corrected (see Decisions). |
| Module B (B.2 Grind clock, B.5 Travel) | §12 | Read. Grind clock sizes 4, 6 and 8 and the Guide's skills agree with §12 through the §3 renames. |
| Module E.10 (World Turns) | §10.1 | Read. E.10 replaces Module C.5 while Module E is on, which matches the §10.1 wording. |
| Module C.3 and Module C.5 | §10.1, §12.1 | Verified by chapter files and the Optional Modules chapter. |

### What to watch in playtest

- Finishing difficulty: Standard 15 + Guard (15 to 18) is easier than the old Hard 18 to Divine 30 with reductions. Check that a vampire's death is still a campaign event.
- Condition ratings of 2 are one point weaker than the old effects. Check that Moonlit, Dust Storm, Thick Mist and similar scenes still matter.
- Bled recovers faster than core injuries at tiers 3 to 5.
- Reduced Woe spends and deleted dusk and night gains: check that night scenes still feel dangerous.

### Open queries

#### Editorial query: Failed finishing roll
- Location: §5.2.
- Type: ambiguity
- Problem: core leaves failure to the entry, so the complication and Woe buy-off are a setting rule.
- Decision needed: none unless you want a different failure outcome.

#### Editorial query: Blood Crisis and Scar
- Location: §7.2.
- Type: ambiguity
- Problem: Thirst 6 replaces the generic Scar trigger. Core §6.3 now allows one Scar per scene (PLAYTEST).
- Decision needed: confirm wording.

#### Editorial query: Equipment citation
- Location: §8.3.
- Type: reference
- Problem: "Generic Playbooks §2" was confirmed at chapter level, not by sub-section.
- Decision needed: none. Check in the Playbooks pass.

#### Editorial query: Old Truth names in other chapters
- Location: other Testament of Dust chapters.
- Type: reference
- Problem: other chapters may still cite the old Truth names and effects, such as a Mist grenade at Tier 3 or the old Sidearm tags.
- Decision needed: none now. Handle in later passes.

#### Editorial query: Mind-seal patch wording
- Location: §9.1 cypher 5.
- Type: ambiguity
- Problem: "+1 to Resist intimidation and *Presence*" doesn't name a core term. Module A treats fixed benefits as written, but the +1 could mean Edge or a bonus die.
- Decision needed: choose the core term.

#### Editorial query: Skill names in Modules A and B
- Location: §3 and §12.
- Type: terminology
- Problem: Module B names Survival and Drive/Pilot (Guide, Quartermaster, Hungry & Thirsty), which §3 renames to Frontier and Ride. §3 shows the renames but doesn't say they apply inside the modules.
- Decision needed: add one sentence to §3, or leave it implied.

#### Editorial query: Grind hardships
- Location: other Testament of Dust chapters.
- Type: terminology
- Problem: Module B renamed Grind "conditions" to "hardships" and notes Testament of Dust isn't updated. Frontier Rules §12 uses only "Grind clocks", but other chapters may say "conditions".
- Decision needed: none. Check in later passes.

#### Editorial query: Renumbered sections
- Location: Frontier Rules §10 and other chapters.
- Type: reference
- Problem: §10 is now 10.1 Contract Sheet, 10.2 Charter-Speech and 10.3 Ill Omens. Other chapters, the skill table and the Quick Reference cite §10.5 and old §5.2, §7.1, §8.1 and §14 content.
- Decision needed: fix in the Descriptor, Playbook, Focus and Quick Reference passes.

#### Editorial query: Status notation
- Location: whole book.
- Type: notation
- Problem: this pass uses signed notation, for example *shaken −2*. Other chapters still use the old form.
- Decision needed: none. Fix in later passes.

### Checks

Done: read the current source of both files, Core Rules §4 to §6, §8 to §10, the Effects table and the Optional Modules chapter, plus Modules A, B and E (E.1 to E.14 and the favours file). Not done: Typst build and layout check, byte-size check, full cross-reference check, Module E.1a (starting cluster) and the Module C bodies beyond C.3 and C.5.

## Later passes

Add a section here for each pass: Descriptors, Playbooks, Focuses, Quick Reference.
