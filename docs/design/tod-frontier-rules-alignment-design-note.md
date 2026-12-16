# Testament of Dust: alignment with the core rulebook

Status: draft for review, 2026-12-15. Branch: `refactor/tod-frontier-rules-pass`. Issue: #88. Not built.

This note is open. The Frontier Rules, Descriptors, Playbooks, Focuses, Quick Reference and Cross-reference passes are recorded below. A Typst build and layout check, and the pull request, are still to do.

It merges these notes, which are removed in the same pass: `tod-frontier-rules-pass-notes.md`, `tod-frontier-rules-citation-check.md`, `tod-frontier-rules-condition-conversion.md`, `tod-frontier-rules-queries-resolved.md` and `tod-frontier-rules-finishing-treatment-check.md` (all in `docs/design/Rules Audit/simplicity-flow/`).

## Purpose and benchmark

Align the setting book with the current core rulebook so it states only what the setting adds. Acheron is the benchmark for minimal setting-specific rules. Use core content wherever it covers the case, delete duplicated rules, and keep legitimate setting-specific skill renames. Design choices are settled one at a time with the maintainer.

## Frontier Rules pass

Scope: `docs/TestamentOfDust/tod-setting-rules.typ` and `tod-setting-rules-8.typ`. `tod-setting-rules-15-design-notes.typ` was untouched in this pass; the Cross-reference pass edited it.

### Decisions

| Area | Decision | Basis |
|---|---|---|
| Special procedures | Killing strikes, staking and Bled special procedures are replaced with core tools. | Author ruling. |
| Skill renames (§3) | Kept: Ride, Old Lore, Science, Frontier, Occult. | Legitimate setting content. |
| Woe gains | Automatic Woe gains at dusk and night are deleted. | Author ruling. |
| Ill Omens | Kept. | Author ruling. |
| Vampire Woe spends | Reduced to Presence, Summon the Household, Uncanny Speed and Blood Reserve. | Author ruling; Acheron scale. |
| Vampire rank | Vampire Kind package: starting Disposition bonus +0, +2, +4, +6 and introduction Woe 1, 3, 5, 8 for Minor, Established, Great and Paramount. Grit, Guard and ratings come from the core adversary rules. | Core lets a setting supply Kind-specific values. |
| Destroying a vampire | A core finishing procedure (Core Rules §10.12). Lethal stakes are announced first, a killing method is needed, and one roll is made against Standard 15 + the vampire's Guard. On a failure the vampire survives, the victory and compromise stand, and the attempt can't be repeated without changed circumstances. Any complication comes from the roll's own outcome, with core Woe buyoff (Core Rules §10.7). | Core leaves the entry to the setting. The failure outcome uses core outcomes only. Author ruling (option a). |
| Bled recovery | Setting intervals replace the core healing intervals for Bled only: tier 1 one night, tiers 2 to 5 one tier per day with care, tier 6 definitive care first (Core Rules §6.6, §6.7). | Author ruling (option b). |
| Transfusion | Definitive care for life-threatening tier-6 Bled, with a willing donor and a kit (Core Rules §6.7). The tier-lowering effect and the PLAYTEST sentence are cut. | Core definitive care. |
| Blood Crisis (§7.2) | Thirst 6 replaces the Taken Out and Scar results at tier 6 (Core Rules §6.3, §6.4). Either Scar from the Thirst follows the core limit of one Scar per scene. A refused Blood Crisis starts no Dying clock unless lethal stakes are established (Core Rules §6.7). | Core Scar limit and Dying rules. Author ruling (option a, and yes on the Dying clock). |
| *Staked* | A Truth created with a Maneuver for 3 Power: 2 for the Truth and +1 so it outlasts the scene. | Core Create price (Core Rules §5, §10.6). |
| Summon the Household | 1 Woe per minion, 3 Woe for a significant NPC. | Core reinforcement pricing (Core Rules §9.2). |
| Scene Truths | Numeric effects become Situational Conditions at rating 2 (Core Rules §5.2), except *false dawn* at 1. The *Mist grenade* creates *thick mist 2*. | Core Truths carry no modifier. Author ruling on ratings. |
| Mist grenade (§9.1) | Raised from Tier 3 to Tier 4 so it can pay for *thick mist 2*. | Module A.1: a cypher generates Power equal to its tier, and a rating-2 Condition costs 4 Power. Author ruling (option a). |
| Sound blaster (§9.1) | Raised from Tier 3 to Tier 4 so it can pay for Attack (*deafened*) and Disrupt. | Disrupt costs 3 Power (Core Rules §5) and a tier-1 status costs 1. Author ruling (option a). |
| Order Sidearm (§9.2) | Trimmed to two tags (*old-world revolver*, *+1 Attack (range)*). *Recognised on sight* and the armoury-log restriction moved into the Ability text. Escalation follows the §8.3 rule. | Module A.2 allows 1 to 2 tags per artifact. Author ruling (option a). |
| Mind-seal patch (§9.1) | The bonus is worded as "+1 Pneuma Edge to Resist intimidation and *Presence*". *Presence* is the §14 vampire Woe spend. | Matches the §8.3 charms and the Pneuma Resist in §14. Author ruling (option a). |
| Skill renames in Modules A and B | The §3 renames apply inside the modules by implication. No sentence is added to §3. | Author ruling. |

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

Checked 2026-12-12, 2026-12-13 and 2026-12-14.

| Citation | Where used | Result |
|---|---|---|
| Core Rules §4.1 (Refresh, Tychē ceiling Refresh + 3) | Ill Omens §10.3 | Verified. |
| Core Rules §6.3 (tier 6 and Scars), §6.4 (Taken Out) | §5.2, §6, §7 | Verified. One Scar per scene is a core PLAYTEST rule; a status that stays at tier 6 gives no further Scar. |
| Core Rules §6.6 (Treatment and Healing) | §6 | Verified. The earlier "§6, Recovery" was corrected. |
| Core Rules §6.7 (Dying, definitive care, immediate death) | §5.2, §6, §7.2 | Verified. Definitive care applies to life-threatening tier-6 harm. Immediate death needs a danger announced before the roll. A Dying clock needs lethal stakes. |
| Core Rules §9.2 (Woe spends) | §14 | Verified. Uncanny Speed's "1 Woe instead of 3" matches the core cost to change an unrevealed action. |
| Core Rules §9.3 (Escalation) | §8.3 | Corrected. Core gives +1 Woe once per item per scene for items carried openly, and +1 Woe before the roll for an Escalation action. |
| Core Rules §10.1, §10.4 (conflict types) | §10.1, §11 | Verified. Settings may add types; each needs a Disposition skill and a skill for every action. |
| Core Rules §10.7 (Costs, Failures and Complications) | §5.2 | Verified. Failure alone generates no Woe and no unrelated GM move. Complications come from outcomes, Risk dice or Woe, with Woe buyoff. Compromise grades don't use Woe buyoff. |
| Core Rules §10.12 (Defeat and Finishing Procedures) | §5.2 | Verified. Victory earns the chance to attempt a finishing procedure, resolved as its entry describes, after the deciding volley and before compromise. The same contest isn't rerun without a materially different objective or changed circumstances. |
| Core Rules §10.11 (Accepting Injury) | §5.2 | Verified. An accepted injury can't cancel a finishing procedure. |
| Core Rules §5 (Effects table) | §8.1, §9.1, §13 | Verified. Create is 2 Power for a Truth or 2 per rating for a Condition, +1 to ignore the end of the scene. Disrupt is 3 Power. |
| Module A (A.1 cyphers, A.2 artifacts) | §9 | Read. A cypher generates Power equal to its tier, in one budget. Artifacts have 1 to 2 tags. Three entries were corrected (see Decisions). |
| Module B (B.2 Grind clock, B.5 Travel) | §12 | Read. Grind clock sizes 4, 6 and 8 and the Guide's skills agree with §12 through the §3 renames. |
| Module E.10 (World Turns) | §10.1 | Read. E.10 replaces Module C.5 while Module E is on, which matches the §10.1 wording. |
| Module C.3 and Module C.5 | §10.1, §12.1 | Verified by chapter files and the Optional Modules chapter. |

### What to watch in playtest

- Finishing difficulty: Standard 15 + Guard (15 to 18) is easier than the old Hard 18 to Divine 30 with reductions. Check that a vampire's death is still a campaign event.
- A failed finishing roll leaves the vampire alive with no retry. Check that this keeps pursuit tense without stalling the table.
- Condition ratings of 2 are one point weaker than the old effects. Check that Moonlit, Dust Storm, Thick Mist and similar scenes still matter.
- Bled recovers faster than core injuries at tiers 3 to 5.
- Reduced Woe spends and deleted dusk and night gains: check that night scenes still feel dangerous.

### Open queries

#### Editorial query: Equipment citation
- Location: §8.3.
- Type: reference
- Problem: "Generic Playbooks §2" was confirmed at chapter level, not by sub-section.
- Decision needed: none. Check in the Playbooks pass.

#### Editorial query: Old Truth names in other chapters
- Location: other Testament of Dust chapters.
- Type: reference
- Problem: other chapters may still cite the old Truth names and effects, such as a Mist grenade at Tier 3 or the old Sidearm tags.
- Decision: partly resolved. The Cross-reference pass read the adversaries file and the Frontier Rules design notes and found none. The character sheet page was not edited (see Cross-reference pass).

#### Editorial query: Grind hardships
- Location: other Testament of Dust chapters.
- Type: terminology
- Problem: Module B renamed Grind "conditions" to "hardships" and notes Testament of Dust isn't updated. Frontier Rules §12 uses only "Grind clocks", but other chapters may say "conditions".
- Decision: partly resolved. The adversaries file, the Frontier Rules design notes and the character sheet page don't use it. The playbook, Descriptor and common files were not re-read in the Cross-reference pass.

#### Editorial query: Renumbered sections
- Location: Frontier Rules §10 and other chapters.
- Type: reference
- Problem: §10 is now 10.1 Contract Sheet, 10.2 Charter-Speech and 10.3 Ill Omens. Other chapters, the skill table and the Quick Reference cite §10.5 and old §5.2, §7.1, §8.1 and §14 content.
- Decision: partly resolved. The Quick Reference appendix and the Frontier Rules design notes now cite the current sections. The character sheet page was not edited.

#### Editorial query: Status notation
- Location: whole book.
- Type: notation
- Problem: this pass uses signed notation, for example *shaken −2*. Other chapters still use the old form.
- Decision: partly resolved. The introduction, the Quick Reference appendix and the adversaries file now use signed notation. The character sheet page still uses the old form.

### Checks

Done: read the current source of both files, Core Rules §4 to §6, §8 to §10 (including §10.7, §10.12 and §10.13), the Effects table and the Optional Modules chapter, plus Modules A, B and E (E.1 to E.14 and the favours file). Not done: Typst build and layout check, byte-size check, full cross-reference check, Module E.1a (starting cluster) and the Module C bodies beyond C.3 and C.5.

## Descriptors pass

Scope: `docs/TestamentOfDust/tod-descriptors.typ`. The character sheet is out of scope.

### Decisions

| Area | Decision | Basis |
|---|---|---|
| Descriptor count | Cut from 20 to 8, two per pool. Kept: Bitten and Coveted (Pneuma); City-Born and Hollow-Eyed (Psychē); Frontier-Hard and Mutated (Sōma); Feral and Silent (Mētis). | Acheron scale (8 setting Descriptors). Author ruling. |
| Entry format | Power and weakness tag pairs become two double-sided tags with Power and Compel text, plus an Identity line. "Frontier hook" becomes "Hook". Entries run in alphabetical order, as in core. | Generic Descriptors §1. Author ruling. |
| Rules text | §1 is one paragraph pointing to Generic Descriptors §1. Players choose from this chapter or the generic list. | Acheron §2.2 format. |
| Hidden Truths | Removed (the +1 Refresh, Tychē Point reveal and 2 Woe forced reveal). | Custom subsystem outside the Acheron benchmark. Author ruling. |
| "Descriptions are not extra mechanics" | Removed. | Author ruling. |
| Sample sentences | Rewritten to use only the eight Descriptors. Playbook and Focus names are unchanged. | Cut Descriptors can't appear. |

The cut Descriptors have generic equivalents. This is guidance, not a rule.

| Cut | Nearest generic |
|---|---|
| Bitter, Superstitious | Suspicious |
| Charming | Charismatic |
| Cold | Serene |
| Scheming | Cunning |
| Devout | Resolute |
| Doomed | Haunted |
| Gentle | Compassionate |
| Greedy | Light-Fingered or Sly |
| Headlong | Reckless |
| Scarred | Weathered |
| Vengeful | Relentless |

### Citations verified against `main`

| Citation | Where used | Result |
|---|---|---|
| Generic Descriptors §1 (Descriptor Rules) | §1 | Verified. A Descriptor gives +2 to one pool, two double-sided tags, a suggested Instinct and an Identity line, and each entry has a Hook. |
| Acheron §2.2 and §2.3 | Whole chapter | Read. Acheron's entry format matches the one used here. |

### What to watch in playtest

- Eight Descriptors may feel thin. Check whether players reach for the generic list.
- Power and Compel text for all eight entries and their Identity lines and Instincts are new drafts.

### Open queries

#### Editorial query: Cross-references to cut content
- Location: Focuses, Playbooks, Quick Reference and other chapters.
- Type: reference
- Problem: the old Hidden Truths section named *Carries Her Mother's Blood*, *Was Kept and Got Out* and *Once Served a Household* as candidates. Other chapters may also cite Hidden Truths, the cut Descriptors or the old power and weakness wording. The code search index returned only the old Descriptors file, so these weren't confirmed.
- Decision needed: none now. The Focuses pass found no other Focus file citing Hidden Truths. Check the Playbooks and Quick Reference passes.

### Checks

Done: read the old and new Descriptors chapter, the Generic Descriptors chapter and Acheron §2.2 and §2.3. Not done: Typst build and layout check, and a cross-reference search of the other chapters.

## Playbooks pass

Scope: `docs/TestamentOfDust/tod-playbooks.typ`, the eight playbook files `tod-playbooks-*.typ`, and the shared `ability` helper in `tod-common.typ`. The character sheet is out of scope.

### Decisions

| Area | Decision | Basis |
|---|---|---|
| Playbook model | Hybrid reskins. The six Frontier names stay (Sellsword, Stalker, Frontier Doctor, Broker, Rider, Occultist). Each entry names the generic playbook's special abilities it uses (Generic Playbooks §3 to §8) and writes out only the setting abilities that replace a generic one. | Acheron scale; Generic Playbooks §1.2 for ability limits. Author ruling. |
| Setting abilities | Guideline: at most one per reskin. Rider's mount counts as its own vehicle for *At the Helm*. Broker, Occultist and the others each replace one generic ability. The Frontier Doctor replaces three (author-approved exception; see Open queries). | Author ruling for the guideline. |
| Format | Tags and abilities use the core format. A shared `ability` helper in `tod-common.typ` lays out Trigger, Cost, Benefit and Limit. | Core four-field ability format. Author ruling. |
| Mutant and Cyborg Hunter | Kept and converted to core format, with every ability written out. Approved exceptions: *Living Weapon* raises one tag to +3, and a new Cyborg capstone, *More Machine Than Man*, replaces the old tier-5 cap. | Author ruling. |
| Warden | Cut. The file `tod-playbooks-warden.typ` is deleted. The playbooks count falls from nine to eight. | Author ruling. |
| Hex (Occultist) | A moderate complication that the GM can cancel for 2 Woe. | Core Rules §10.7 (complications and Woe buyoff). Author ruling. |
| Flash grenades | Create *false dawn 1* for one exchange (2 Power). | Frontier Rules §13. Author ruling. |
| Design Notes (§10) | The Balance Targets table is cut. §10.1 is a short list of playtest flags. | Author ruling. |
| Index wording | Says that Frontier playbooks replace the generic ones, and that reskins use the generic abilities. | Matches the hybrid model. |
| Descriptors and contents | Sample Descriptor sentence now uses *Silent Sellsword*. The setting book's contents table says 8 Descriptors and drops Warden. | Follows from the Warden cut and the Descriptors pass. |

### Commits

`3621605` (batch 1: Sellsword, Stalker, Frontier Doctor), `137641d` and `7b14a58` (shared helper and batch-1 conversion), `93c210b` (batch 2: Broker, Rider, Occultist), `43bfb82` (Mutant and Cyborg Hunter), `61eb121` (Warden file deleted), `8bcd1bb` (contents table), `f65abf5` (index wording and Design Notes).

### What to watch in playtest

- Mutant and Cyborg Hunter each take two free tagged features. Check that they don't outshine the reskins.
- *More Machine Than Man* gives 2 extra armour tiers without the Mētis Effort penalty. Check it against *Armour plating* and that Science and EMPs still threaten a cyborg.
- *Living Weapon* (+3 tag, +1 Power) and *Full Transformation* are exceptions to the core Power ceiling. Check that neither crowds out others.
- *Outrun the Night* gives +3 Disposition and doesn't stack with *At the Helm* (+2). Check Rider chases against the Kept.
- *Hex* costs a Tychē Point and can be bought off for 2 Woe. Check that it doesn't land on every boss roll.
- The Frontier Doctor's three setting abilities may outweigh the other reskins.

### Open queries

#### Editorial query: Frontier Doctor setting abilities
- Location: `tod-playbooks-frontier-doctor.typ`, §3.1.
- Type: design
- Problem: the Doctor replaces three generic abilities (*Treat the Bled* for Decipher, *★ Serum* for *★ Connect the Dots*, *The Blood Bank* for the Master of the Field capstone). This exceeds the one-per-reskin guideline.
- Decision: resolved. Keep all three. Author-approved exception to the one-setting-ability guideline. Watch it in playtest (see above).

#### Editorial query: Reconstructed helper lines
- Location: `tod-common.typ`, `ability` helper.
- Type: format
- Problem: the helper's Benefit and Limit lines were reconstructed when the helper was added.
- Decision needed: none. Check against the build and Generic Playbooks §1.2.

#### Editorial query: References to cut ability text
- Location: Focuses, Quick Reference and other chapters.
- Type: reference
- Problem: other chapters may cite cut abilities, "Momentum" (house name Fortune), or killing-strike wording.
- Decision: partly resolved. The Focuses pass fixed the Focus files, the Quick Reference pass removed the killing-strike wording from the appendix, and the Cross-reference pass removed it from the adversaries file and the Frontier Rules design notes. The character sheet page was not edited.

#### Editorial query: Warden still named in other files
- Location: the character-sheet page's playbook grid.
- Type: reference
- Problem: the grid still names Warden. The three Focus suggestions in `tod-focuses.typ` were fixed in the Focuses pass (Sellsword replaces Warden).
- Decision needed: none. The character sheet is out of scope.

#### Editorial query: Stale Quick Reference
- Location: setting book appendix.
- Type: reference
- Problem: the appendix still carried killing-strike, staking-equivalence, Dusk Woe and the old Woe-spend list.
- Decision: resolved in the Quick Reference pass (commit `6c9a136`).

#### Editorial query: Contents commit message
- Location: commit `b70ee40`.
- Type: record
- Problem: its message says it updated the contents. It didn't; `8bcd1bb` did.
- Decision needed: none. Recorded here.

### Checks

Done: read the old and new playbook files, the generic playbooks and the Frontier Doctor file as pushed. Not done: Typst build and layout check, and a full cross-reference check of the other chapters.

## Focuses pass

Scope: `docs/TestamentOfDust/tod-focuses.typ` and the seven category files `tod-focuses-bloodline.typ`, `-hunter.typ`, `-oldworld.typ`, `-occult.typ`, `-village.typ`, `-frontier.typ` and `-household.typ`. The Focus count falls from 20 to 16. The character sheet is out of scope.

### Decisions

| Area | Decision | Basis |
|---|---|---|
| Format | Core Focus format: a PC link, two double-sided tags with Power and Compel text, and four-field abilities (Trigger, Cost, Benefit, Limit) through the `ability` helper. Focus rules are unchanged from Generic Focuses §1. | Author ruling. |
| Cuts | Four Focuses: *Hunts the Beasts of the Frontier*, *Heals the Bled*, *Rides a Cyborg Horse* and *Reads the Ruins of History*. Each mostly duplicates a generic Focus or a playbook ability. The cyborg horse stays as §8.3 gear and can be a Signature Vehicle. | Author ruling; Acheron scale. |
| Bloodline | Both Focuses kept. The *Knows How They Die* option and three dhampir table options are cut. *Rare blood* and *Costly blood* are kept as a note. *Household Ways*' bonus die moved into tag Power. *Awaken the Blood* stays at +2 dice. Compel choices stay in the tag text. | Author ruling. |
| *Mother's Blood* | Restores Sōma on a Second or Third rest out of direct sunlight, and restores nothing while *Hungry & Thirsty* applies. | Core Rules §6.5; Module B. Author ruling. |
| Hunter | *Stake and Finish* replaces *Killing Mastery*: a staked vampire counts as having a killing method (an exception to Frontier Rules §8.1). *Prepared Ground* reduces a trap Create by 1, minimum 1. *Beat the Competition* is an Advance that removes an extra segment from a rival's project clock. *Nothing Held Back* burns a tag for +2 Power instead of +1. | Author ruling. |
| Old-World | All three kept. *Talk You Through It* costs 1 Check. *Carries a Passenger* keeps both the relay range and the open-sky d12 rule. | Author ruling. |
| Occult | Both kept. *Sworn Truce* replaces *Faith Unbroken*. *Feedback* costs 1 Pneuma. In *Take the Hand* the machine takes harm normally and the user pays Pneuma each exchange they hold it. *Holy Symbol* creates the personal status *warded +X* against one believing vampire. | Author ruling. |
| Village | *Heals the Bled* cut. *Old-World Steel* has free attunement. *Field Armourer* keeps its once-per-mission armour absorption. | Author ruling. |
| Frontier | *The Stranger's Look* lets you use Sōma for Intimidate Effort, because Intimidate is already a Pneuma skill. | Author ruling. |
| Household | *Reads the Ruins of History* cut. *Once Served a Household* kept despite overlapping *Was Kept and Got Out*. *Bridge Between Worlds* costs 2 Power. | Author ruling. |
| Index | Focuses numbered 1 to 16. The Suits column uses Sellsword where it named the Warden. The Focus Rules table lists "Tags" as two double-sided tags, and the tag-cap citation points to Generic Focuses §1.3. | Author ruling; Warden deleted; Generic Focuses §1.1 and §1.3. |

### Citations verified

| Citation | Where used | Result |
|---|---|---|
| Frontier Rules §3 (skill table) | *The Stranger's Look* | Verified. Intimidate is a Pneuma skill. |
| Frontier Rules §11 (setting conflict types) | *Turn the Bond* | Verified. Duel of Wills is a setting conflict type; Deceive is its Feint skill. |
| Frontier Rules §7.1 (Sun-Sick) | *Mother's Blood* | Verified. Healing abilities don't work while Sun-Sick is at tier 1 or higher. |
| Frontier Rules §8.1 (killing methods) | Hunter and Household abilities | Verified. The base upgrade is 3 Power; *Find the Killing Way* costs 2, *The Master's Secrets* 1. |
| Frontier Rules §10.1 (contracts) | *Beat the Competition* | Verified. Rival crews use E.10, or C.5 without Module E. |
| Module C.5 and Module E.10 | *Beat the Competition* | Verified. PC actions tick faction clocks forward or back with Advance. |
| Core Rules §6.5 (rests) | *Mother's Blood* | Verified. First to Fourth rests; Second and Third are the short rests, as the generic *Regeneration* uses them. |
| Module B (Hungry & Thirsty) | *Mother's Blood* | Verified. First to Third rests restore nothing under the condition. |
| Core Rules §5 (Effects) | *Feedback*, Create prices | Verified. Attack buys a status at 1 Power per tier. In a scripted conflict it buys only what the conflict rules permit, so *Feedback* states the explicit permission. |
| Adept *Ward* (chapter 5.8) | *Holy Symbol* | Verified. Same *warded +X* mechanics (never a roll modifier, drops by 1, ends at 0). The Focus is narrower: one believing vampire's supernatural harm. |
| Generic Focuses §1.1, §1.3 and §2 | Index table, tag-cap citation, Focus names | Verified. Focuses have two fixed double-sided tags. The tag-cap rule is in §1.3 (the old §9.2 no longer exists). The 24 Focuses and the names cited in the index exist. |

### What to watch in playtest

- *Shared Spirit* adds +1 Disposition per kin, so it could scale with a large clan.
- *Field Armourer* absorbs a tier-4+ hit once per mission.
- *Mother's Blood* gives nothing under *Hungry & Thirsty*. Check that it isn't dead during journeys.
- *Feedback* inflicts mental statuses on vampires. Core has no vampire immunity to them, so this is a setting choice.
- *Talk You Through It* and *Hunter's Smith* cost a Module B.4 Check, and *Old-World Steel* uses an 8-segment downtime clock and Module A.2. They do little if those modules aren't in play.
- The Passenger needs something it wants brought to it in the Players' Turn. Check that this upkeep doesn't become a chore.
- *Beat the Competition* needs rival crews modelled as factions with project clocks.
- A PC with both *Holy Symbol* and the Adept's *Ward* shares one *warded* track.

### Open queries

#### Editorial query: Generic Focus names
- Location: `tod-focuses.typ`, §1.
- Type: reference
- Problem: §1 cited generic Focus names and a count of 24, listed Power and Weakness tags in the Focus Rules table, and cited the tag-cap rule as Generic Focuses §9.2.
- Decision: resolved. The names and the count of 24 were checked against Generic Focuses §2. The table now lists two double-sided tags (§1.1), and the tag-cap citations point to §1.3.

### Checks

Done: read all seven category files and the index before and after the edits; read Frontier Rules §3 to §14, Core Rules §5 (Effects), Modules B, C.5 and E.10, the Adept chapter, and Generic Focuses §1 and §2. Not done: Typst build and layout check.

## Quick Reference pass

Scope: the introduction and the Frontier Quick Reference appendix in `docs/TestamentOfDust/testament-of-dust-v2-setting-book.typ`. Commits `6c9a136` and `06380c1`.

### Decisions

| Area | Decision | Basis |
|---|---|---|
| Day and Night | Dusk and Night no longer give automatic Woe. Dusk and Dawn are one scene each. Night points to the §14 vampire Woe spends. Dawn keeps the end-of-scene *Sun-Sick* tier 2. | Frontier Rules §4; Frontier Rules pass ruling on Woe gains. |
| Sun-Sick | The long procedure is replaced by the §7.1 gains table, the +1 Sōma Edge, the healing block, *burning −1* at tier 4, recovery and the tier-6 pointer to core. A full day in direct sun at tier 5 or higher is a killing method, not an automatic destruction. | Frontier Rules §7.1, §8.1; Core Rules §6.3, §6.4. |
| Destroying a vampire | "Restricted Staking Equivalence" is replaced by a short section: *staked* costs 3 Power and isn't a killing method; a finish needs lethal stakes and a killing method; one roll against Standard 15 + Guard; a failure leaves the vampire alive with no retry. | Frontier Rules §5.2, §8.1; Core Rules §10.12. |
| Woe spends | The nine-row table is cut to Presence (1), Summon the Household (1 per minion, 3 for a significant NPC), Uncanny Speed (1) and Blood Reserve (3), each with a short effect. | Frontier Rules §14. |
| Frontier Skills | Kept as written. | Frontier Rules §3. |
| Introduction | The contents table says 16 setting Focuses. The notation example reads *wounded −2*. The appendix row in the contents table now names Sun-Sick and destroying a vampire. | Focuses pass; signed status notation. |

### Citations verified

Checked 2026-12-15 against the branch.

| Citation | Where used | Result |
|---|---|---|
| Frontier Rules §3 (skill list) | Frontier Skills table | Verified. Five renames. |
| Frontier Rules §4 (Day and Night) | Day and Night | Verified. Dusk and Dawn are one scene; Night allows §14 spends. |
| Frontier Rules §5.2 (Hard to Kill) | Destroying a Vampire | Verified. Finishing procedure, Standard 15 + Guard, no retry. |
| Frontier Rules §7.1 (Sun-Sick) | Sun-Sick | Verified. Gains table, Edge, healing block, *burning −1*, recovery, full-day killing method. |
| Frontier Rules §8.1 (killing methods) | Destroying a Vampire | Verified. *Staked* is a 3-Power Truth and not a killing method. |
| Frontier Rules §14 (Woe spends) | Woe Spends table | Verified. Four spends, costs and effects as listed. |
| Core Rules §10.12 | Destroying a Vampire | Verified earlier in the Frontier Rules pass. |

### What to watch in playtest

- The appendix gives only a short effect for each Woe spend. Check that a GM can run them from the appendix without turning to §14.
- The appendix no longer lists a Dusk or Night Woe gain. Check that night scenes still feel dangerous (see the Frontier Rules pass).

### Open queries

#### Editorial query: Appendix contents row
- Location: the contents table in the introduction.
- Type: wording
- Problem: the appendix row didn't mention the Sun-Sick and Destroying a Vampire sections.
- Decision: resolved. The row now reads "Day and night, Sun-Sick, destroying a vampire, Frontier skills and vampire Woe spends at a glance" (commit `06380c1`).

#### Editorial query: Cross-references in other chapters
- Location: other Testament of Dust chapters and the character sheet.
- Type: reference
- Problem: other chapters may still cite the old section numbers, Truth names, status notation, Grind "conditions" or killing-strike wording.
- Decision: partly resolved. See the Cross-reference pass.

### Checks

Done: read the full setting book file, Frontier Rules §1 to §8 and §14 as pushed, and the resulting file after the push. Not done: Typst build and layout check, including the appendix tables.

## Cross-reference pass

Scope: `tod-adversaries.typ` (§16), `tod-setting-rules-15-design-notes.typ` (§15) and a read of `tod-character-sheet-page.typ`. The adversaries file reaches the book through the design notes file. The character sheet is out of scope for this branch.

### Decisions

| Area | Decision | Basis |
|---|---|---|
| Vampire construction (§16.1) | The Grit column and "Grit already includes the bonus" are removed. Grit, Guard, Shrugs, ratings, Roles and Special limits come from the core Rank table. The table keeps tag counts, starting Disposition bonus and introduction Woe. The bonus is added to starting shared Disposition on top of Grit. | Frontier Rules §5.1; core Rank table. Author ruling (option a). |
| Kind package (§16.2) | Hard to Kill, Blood Debt, the killing-strike bullet and the Pride bullet are rewritten to point to Frontier Rules §5.2, §5.4, §7.1 and §8.1 and to Core Rules §6.3, §6.4 and §10.12. The Woe spends bullet lists the four §14 spends. The Specials table is unchanged except *bled −2* notation. | Frontier Rules §5 to §14. Author ruling. |
| Frontier Rules design notes (§15) | The Hard to Kill bullet names the finishing procedure; the Bled bullet follows core harm rules instead of "tier 6 is death"; charter-speech cites §10.2. | Frontier Rules §5.2, §6, §10.2. |
| Character sheet page | Left out of this branch. | Author ruling. |

### Citations verified

Checked 2026-12-15 against `main`.

| Citation | Where used | Result |
|---|---|---|
| Core Adversaries Rank table | §16.1 | Read. Grit 3, 5, 8, 12; Guard +0 to +3; tags 2/1, 3/1, 4/2, 5/2. The core table says not to add a setting bonus again when listed Grit includes it. |
| Core Adversaries §7.1, §7.2 (Last Stand, Fail-safe) | §16 intro | Verified. |
| Core Adversaries §7.3 (Deferred Special Injuries) | §16 intro, *Feed* | Verified. Applies to Specials that explicitly refer to it. |

### What to watch in playtest

- Vampire tag counts (3/1, 4/1, 5/2, 5/2) are one more power tag than core at Minor, Established and Great. They match Frontier Rules §5.3 (3 to 5 power tags). Check that they don't overstate vampires.
- Starting Disposition bonus is now explicitly additional to core Grit. Check encounter budgets, since the core budget counts Threat as Grit only.

### Open queries

#### Editorial query: Character sheet page
- Location: `tod-character-sheet-page.typ`.
- Type: reference
- Problem: the page still names Warden, carries the old Sun-Sick procedure, the "Restricted Staking Equivalence" block, Dusk +2 Woe and Night +1 Woe, the old Bled tier table and old notation (*Bled-1*).
- Decision needed: none now. Left out of this branch. Fix in a separate pass.

#### Editorial query: Files not re-read
- Location: `tod-playbooks.typ`, `tod-descriptors.typ`, `tod-common.typ`, `2d12-character-sheet-v2.typ`.
- Type: reference
- Problem: these were not re-read in the Cross-reference pass. The playbook and Descriptor files were checked in their own passes.
- Decision needed: none now.

#### Editorial query: Vampire tag counts
- Location: `tod-adversaries.typ` §16.1.
- Type: design
- Problem: vampire tag counts exceed the core Rank table at three Ranks.
- Decision needed: keep (matches Frontier Rules §5.3), or use core counts.

### Checks

Done: read `tod-adversaries.typ`, `tod-setting-rules-15-design-notes.typ` and `tod-character-sheet-page.typ` on the branch, and the core Adversaries chapter (card, Rank table, Kind packages, §6 and §7). Not done: Typst build and layout check, and a search of the files listed under "Files not re-read".

## Later passes

None planned. Remaining work: the Typst build and layout check, and the pull request.
