# Changelog

All notable changes to the 2d12 Game System will be documented here.

Format loosely based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/). Dates are ISO 8601 (YYYY-MM-DD).

## [Unreleased]

### Added — The Tallow Barrow: Acheron one-shot (2026-12-18)

- Added `docs/OneShots/the-tallow-barrow/`: a README, four Markdown sections and an A4 playtest feedback sheet for an Acheron one-shot set in the Karuun Barrows, for five beginner characters, over 4 to 6 hours.
- Investigation runs on Module F (Inquiry and Revelation), with the case clock *The Dark Comes Up*. Module G (Spellcraft) and Module E (Factions) are optional. The layout follows *The Unfinished Effigy*.
- Three powers hold the barrow and fear one another: the lost diggers in the dark, the Wick-Saints in the light and the Drinker in the water. The Candle-Father is a false boss, and the treasure on the threshold is the lock.
- Original work, all rights reserved like the rest of the repository. It was written independently and takes no text, names, maps or rewards from any published adventure (`04-rewards-and-aftermath.md` §4.5).
- Every number is PLAYTEST. Rulings settled in review: a card may take a Special from another Kind's package at its listed cost (cross-Kind Specials, `03-adversaries.md`); the Counterweight is a ★ Module A artifact (§4.2); each Wick-Saint has its own True Name, written for the Eldest Saint; the Drinker is a Spirit run as Bound dead, following *The Unfinished Effigy*. Module A is now listed as optional. No core rules or setting source files changed. Every section is below 28,000 bytes.

### Fixed — Web edition build (2026-12-17)

- `web/build_html.py`: chapter references (`@chapter-descriptors[Chapter]` and the other two Step 5 links) now read "Chapter V" and link to the chapter page. The web `chapter()` accepts `ref-label`.
- The web build had been failing on Appendix C (Printable Game Aids) and the Author's Note, which Pandoc can't read. Both are now left out of the web edition and stay PDF-only.
- Built locally with Pandoc 3.7.0.2; the unit tests pass.

### Changed — Core Rules §3: Step 5 links to the character-option chapters (2026-12-16)

- Character Creation at a Glance, step 5 (`chapter-2.3-character-creation.typ`): Descriptor, Playbook and Focus now point to Chapter V, Chapter VI and Chapter VII. The link to §3.1 is removed from that step.
- `chapter()` in `common.typ` takes an optional `ref-label`; the Descriptors, Playbooks and Focuses chapters set `chapter-descriptors`, `chapter-playbooks` and `chapter-focuses`. No visible change to the chapter pages. Compiled with Typst 0.15.0 (without the book fonts); CI rebuilds the PDF.

### Changed — Testament of Dust: setting book aligned with the core rulebook (2026-12-15)

- Whole setting book (`docs/TestamentOfDust/`): rewritten to state only what the setting adds, using core tools wherever they cover the case, with Acheron as the benchmark for minimal setting rules. The skill renames (Ride, Old Lore, Science, Frontier, Occult) and Ill Omens are kept.
- Frontier Rules (`tod-setting-rules.typ`, `tod-setting-rules-8.typ`): vampires are core adversaries with a small Vampire Kind package: starting Disposition bonus +0, +2, +4, +6 and introduction Woe 1, 3, 5, 8 for Minor, Established, Great and Paramount. Destroying a vampire is a core finishing procedure (Core Rules §10.12): lethal stakes announced beforehand, a killing method, and one roll against Standard 15 + the vampire's Guard. A failed roll leaves the vampire alive and can't be repeated without changed circumstances. *Staked* is a Truth created with a Maneuver for 3 Power and is not a killing method.
- The Bled and Sun-Sick (§6, §7): use core treatment, Scar and Dying rules (Core Rules §6.3 to §6.7). Bled keeps its faster recovery intervals as a setting exception. A transfusion is definitive care for life-threatening tier-6 Bled. Leaving a vampire at Sun-Sick 5 or higher in direct sun for a full day is a killing method, not automatic destruction. A refused Blood Crisis starts no Dying clock without lethal stakes.
- Scene Truths (§13) and cyphers (§9.1): numeric Truth effects become Situational Conditions at rating 2, except *false dawn* at 1. The Mist grenade and Sound blaster rise from Tier 3 to Tier 4 so they can pay for their effects. The Order Sidearm is trimmed to two tags.
- Woe spends (§14): reduced to Presence, Summon the Household, Uncanny Speed and Blood Reserve. The automatic dusk and night Woe gains are deleted.
- Descriptors: 20 cut to 8 (two per pool), each in the core format with two double-sided tags, an Identity line and a Hook. Hidden Truths removed.
- Playbooks: the six Frontier playbooks are reskins of the generic ones. Each entry lists the generic abilities it uses and writes out only the setting abilities that replace one. Mutant and Cyborg Hunter keep all their abilities, in the core four-field format. Warden is cut, so eight playbooks remain. The Frontier Doctor keeps three setting abilities as an approved exception.
- Focuses: 20 cut to 16, in the core format with a PC link, two double-sided tags and four-field abilities. *Hunts the Beasts of the Frontier*, *Heals the Bled*, *Rides a Cyborg Horse* and *Reads the Ruins of History* are cut as duplicates of generic Focuses or playbook abilities. The Focus Rules table and the tag-cap citation now match Generic Focuses §1.1 and §1.3.
- Quick Reference and introduction: the appendix is rewritten for the new rules (Day and Night, the Sun-Sick table, Destroying a Vampire, Frontier Skills, the four vampire Woe spends). The contents table now says 8 Descriptors, 16 Focuses and eight playbooks, and status notation is signed (*wounded −2*).
- Adversaries (`tod-adversaries.typ`) and Frontier Rules design notes: the vampire construction table now takes Grit, Guard, ratings and Special limits from the core Rank table, with the starting Disposition bonus added on top of Grit. The Hard to Kill, Blood Debt and Woe spend text points to the current Frontier Rules sections.
- New shared `ability` helper in `tod-common.typ` for the four-field abilities. `tod-playbooks-warden.typ` is deleted.
- Marked for playtest: finishing Difficulty (Standard 15 + Guard, was Hard 18 to Divine 30), Condition ratings of 2, Bled recovery intervals, reduced Woe spends, the Frontier Doctor's three setting abilities, *Living Weapon* and *More Machine Than Man*, and the vampire tag counts (3/1, 4/1, 5/2, 5/2).
- Not changed: the character sheet page (`tod-character-sheet-page.typ`) and `2d12-character-sheet-v2.typ`; the character sheet page still names Warden and carries the old Sun-Sick, staking and Bled text. Not built or rendered; CI rebuilds the PDF on `main`.
- Design note: `docs/design/tod-frontier-rules-alignment-design-note.md`. Issue: #88.

### Removed — US Letter paper size from the print edition and character sheet (2026-12-15)

- The print edition is A4 only. Removed the US Letter build from `scripts/build-print-pdf.sh` (the paper argument now accepts only `a4` and defaults to it) and `build-core-print.yml`, and the Letter-only 92% scaling of the quick reference sheets in `qr-sheet-style.typ`. `print-paper` in `common.typ` is always `a4`.
- CI now writes only `pdf/the-2d12-system-v2-core-rulebook-print-a4.pdf` and deletes the old `pdf/the-2d12-system-v2-core-rulebook-print.pdf` on its next run.
- The standalone generic character sheet (`generic-character-sheet.typ`) is now A4 instead of US Letter. It is still two pages and no content changed.

### Added — Core Rulebook print edition (2026-12-15)

- New print-friendly build of the core rulebook from the same Typst source, switched on with `--input print=true` (`print-mode` in `docs/2d12System/common.typ`). Greyscale palette on white paper; the cover, chapter dividers and sidebars drop their dark fills; table headers use a light grey fill with dark text; art placeholders are omitted; playbook art is lightened greyscale.
- Duplex layout: inside margin 24 mm, outside 14 mm, and each chapter divider opens on a right-hand page. A blank inside-front-cover page follows the cover, so the credits open on a right-hand page, and blank pages at the end bring the page count to a multiple of 4 for booklet printing. Paper is A4.
- New `scripts/build-print-pdf.sh` makes the greyscale art copies in `build/print-art/` and compiles the PDF. New workflow `build-core-print.yml` writes `pdf/the-2d12-system-v2-core-rulebook-print.pdf` and `-print-a4.pdf` after a merge. New `.gitignore` for `build/`.
- Appendix C is renamed Printable Game Aids (`chapter-9-appendix-c-printable-game-aids.typ`, was `chapter-9-appendix-c-blank-adversary-cards.typ`) and now holds, in both editions: the generic character sheet (2 pages), the two one-page player quick reference sheets (The Core Resolution Roll, Scripted Conflicts) and the four blank adversary cards on one portrait page in a 2 × 2 grid. In the print edition each aid starts on a right-hand page, so the sheets print double-sided.
- The character sheet's pages moved to `generic-character-sheet-pages.typ` as a function, so the book can embed them in its own palette and fonts. `generic-character-sheet.typ` still builds the standalone sheet. The quick reference sheets are functions in the same way. The standalone sheets render unchanged; the standalone `blank-adversary-cards.typ` sheet stays A4 landscape.
- The Author's note no longer has a chapter divider page. It opens on an ordinary page under its own heading with no running header.
- No rules change. Apart from Appendix C and the Author's note, the screen edition's text and layout are unchanged.
### Fixed — Core Rulebook Table First-Column Overflow (2026-12-15)

- Widened the first columns of three tables in `chapter-5-playbooks.typ` so their text no longer runs into the next column: What a Playbook Gives You (§1.1, 17% to 23%), Rules References Used in Abilities (§1.3, 14% to 22%) and Load (§2.1, 9% to 14%).
- Started Weal and Woe (§9) on a new page in `chapter-2.9-weal-and-woe.typ`. At the foot of a page, the last Weal row overlapped the row above and the footer. No rule text changed.

### Added — Core Rulebook Appendix C, Blank Adversary Cards (2026-12-11)

- New Appendix C in the core rulebook, after Appendix B (Glossary): a divider page and one A4 landscape page with four blank adversary cards (`docs/2d12System/chapter-9-appendix-c-blank-adversary-cards.typ`, section *Four Cards*, label `<app-blank-adversary-cards>`).
- New standalone sheet `docs/2d12System/blank-adversary-cards.typ`: the same four cards on one A4 landscape page, styled like the generic character sheet.
- Both use the shared card in `docs/2d12System/blank-adversary-card.typ`. Each card follows Adversaries §2, The Card: Name, Threat, Kind, Rank and Role; boxes for Grit, Guard, Shrugs / Bodies and Armour; boxes for Attack, Defend, Feint, Maneuver and Other; and write-on lines for Harm, Power, Weakness, Kind traits, Role trait, Specials, Tell and Wants.
- No rules change.

### Changed — CONTRIBUTING Acheron row (2026-12-11)

- Where Things Live: the Acheron row no longer says it is drafted on `feat/acheron-setting-draft`, because the setting draft is on `main` (#81).

### Added — Acheron setting draft (2026-12-11)

- New draft setting folder docs/Acheron/: a gritty, low-fantasy sword-and-sorcery setting with a world overview, eight setting Descriptors, six draft Focuses, a configuration of Modules G and H, equipment and treasure, and a seven-card bestiary. It uses the six generic Playbooks and adds no core rule.
- Sorcery uses Module G with the campaign Magic Truth Magic Is Hungry (Risky 2), eight of the twelve Elements, and all three Module G.8 costs (Corruption, Debt, Blood Price). Blood Price under Hungry reaches the Risky 3 cap.
- Module H (True Names) is used as an optional dependency. It merged to main in #80 and is itself marked PLAYTEST.
- The six Focuses use the full generic Focus format: two double-sided tags, a PC link, a fixed Tier 1, and a choice of two at Tiers 2 and 3 with one ★ at Tier 3. Each belongs to the Generic Focuses chapter for its category (§3 Combat to §8 Weird).
- River-Marked (Weird Focus) gives a Water rote at Tier 1 through Module G.1 Witch Talent. Its Tier 2a ability rerolls the Risk die once per scene, as an explicit exception to the generic rule in Core Rules §2.8.
- Uses the acheron commit scope, now in CONTRIBUTING.md on main.
- The bestiary adds a Dead Kind package: no Morale, immune to fear and Intimidate, one weakness tag naming what holds it, and Specials Dread, Clutching Hands, Grave-Chill (3 Woe), Rise Again and Drag Under. Mindless dead have no Feint; Bound dead think and have a True Name (Module H). The Drowned Hierophant is Bound dead and takes Rise Again in place of Call for Help.
- Marked PLAYTEST. Gear is expressed as tags only; PC armour is unresolved. Not built or playtested; Markdown only, no PDF.
- Design note: docs/design/acheron-setting-design-note.md. Issue: #78.

### Added — Player quick reference sheets (2026-12-11)

- Two new one-page A4 player sheets for The 2d12 System core rulebook, separate from Appendix A (Quick Reference). They cover the main flow of play only and leave out GM-only material.
- `docs/2d12System/qr-sheet-core-resolution.typ`: the Core Rules §2 action sequence, modifiers, Difficulty ladder, odds, bonus dice and Effort, outcomes and Power, Effect prices (§5), Weal spends (§9.1) and complication responses with Resistance (§2.6, §6).
- `docs/2d12System/qr-sheet-conflicts.typ`: Core Rules §§10.1–10.13 from setup to compromise: conflict types, setup and Superiority, scripting and rotation, action interactions, Power spending, conflict limits, accepting injury, defeat, compromise and concession.
- `docs/2d12System/qr-sheet-style.typ` holds the shared page style, using the rulebook palette and fonts from `common.typ`.
- New workflow `build-quick-reference-sheets.yml` builds both sheets into `pdf/` on `main`. CONTRIBUTING's What CI does table lists it.
- No rules changed. Two Playtest Values are marked on the sheets: Woe-bought bonus dice and one pending Gain Position per side. Rule changes to §2, §5, §6, §9.1 or §§10.1–10.13 now need these sheets updated too.

### Changed — Split Aetas Obscura setting bible (2026-12-11)

- `docs/AetasObscura/aetas_obscura_setting_bible.md` (149,569 bytes) is split into `docs/AetasObscura/aetas-obscura-setting-bible/`: a `README.md` with the title, Table of Contents and the files in reading order, plus 11 parts of 5–18 KB: `01-premise-and-world.md` (§1–2), `02-cosmology.md` (§3 to How Magic Works), `03-secret-history-nephilim.md` (§3.4, 3.4.A), `04-secret-history-ages.md` (3.4.B–3.4 F, Who Knows What), `05-concordat-and-seven-seals.md` (§4, §5, 5.1), `06-sanguine-courts.md` (5.2), `07-twilight-courts-and-black-pharaoh.md` (5.3–5.4), `08-dagon-yith-apokryphon.md` (5.5–5.7), `09-cult-of-mormo.md` (5.8), `10-historical-magi.md` (§6) and `11-locations-timeline-running-glossary.md` (§7–9, §11).
- Text moved unchanged. Only link targets changed: 72 cross-references now name the part file (`05-concordat-and-seven-seals.md#51-the-concord-of-the-seven-seals`). Ten anchors that were already broken are left as they were.
- The old path is now a stub that links to the new folder. `setting-book/README.md` points its Canon line to the new folder.
- Closes #83.

### Changed — CONTRIBUTING brought up to date (2026-12-11)

- Submitting a Change: contributors check layout locally but no longer commit PDFs. A new What CI does section lists the five workflows, the `[skip ci]` PDF commits on `main` and the web edition PR to SkroxiousDM/SkroxiousDM.
- Where Things Live now covers the split chapter files, both character sheets (fixing the old character-sheet path), Aetas Obscura, Acheron, `docs/OneShots/`, `docs/playtest/`, `docs/Playtest tools.md`, the drafts folder and `web/`. `pdf/` is marked as CI-only.
- Commit scopes added: `acheron`, `oneshot`, `playtest`, `web` and `ci`. Modules use `core`.
- A new Optional Modules section covers file naming, the next free letter, the Optional Modules chapter updates, PLAYTEST marking, design notes, feature branches and the CHANGELOG entry format.
- A new AI editors section: agree the scope, get approval before changing the repository, decide design flags one at a time, and make one commit per changed file in multi-file passes. The one-commit-per-file rule also applies to everyone in step 5.
- When a change ripples: the search now includes both character sheets, the modules, the one-shots and the setting Markdown files.
- File size and splitting large files: a new 12-step procedure for splitting a file over 28,000 bytes. It covers finding large files, choosing split points and names, moving text unchanged, `#include` and Markdown index files, comparing before and after builds with `pdftotext`, one commit per file in a build-safe order, and the CHANGELOG entry and PR.

### Added — Module H: True Names (2026-12-11)

- New optional module, Core Rules Module H, for use with Module G (Spellcraft). A True Name is a one-sentence statement of a creature's central truth, usually beginning "I always" and running 1d6+2 words. It is recorded like a Truth about its owner but adds nothing to rolls, and it is never a core clue.
- Words are learned through Module F Insight (a Probe or Buy can give a Word), through a Name-Divining spell, or placed by the GM in sources, bargains and dangerous places.
- Guessing and commanding are Name spells under Module G casting. A guess is Standard 15 with 1 word missing, Hard 18 with 2, and Formidable 21 with 3 or more. A command needs a fully known name, which acts as a Taglock that isn't used up; a command related to the sentence is one step easier (−3 to the Difficulty).
- Exposure is defined only in H.4, not added to the Module G danger table. The GM names it in addition to the listed dangers. It is an ordinary complication: minor (the owner senses it is being named), moderate (the owner learns 1 word of the caster's name) or major (2 words). It counts as backlash under Module G's optional Corruption cost.
- Sharpening: when the owner obeys a command unrelated to its sentence, the GM adds a limitation of 1d6 words. The caster must relearn the name before commanding again, and Weal and Woe can't buy it.
- Optional Modules chapter: blurb, Combining Modules, Sources and includes updated. Adapted from "True Names in Elf Games" by W. F. Smith.
- Marked PLAYTEST (guess Difficulties, the related-command step and the Exposure severities). Not built or rendered; CI rebuilds the PDFs on `main`.
- Review notes: `docs/design/Rules Audit/simplicity-flow/true-names-pass1-notes.md`.

### Added — Module G: Spellcraft (2026-12-10)

- New optional module, Core Rules Module G. Spells combine an Element, an Art and a Conduit, adapted from *Witchery* (2022). Arts limit which existing Effects a spell can buy; no new Effects are added.
- Casting costs 1 Pneuma and rolls Arcana. Difficulty uses the Adept working table, the spell's Element supplies Tag Power, and any complication is a backlash drawn from a named danger.
- A session-zero Magic Truth sets spells' Risky rating (not Risky to Risky 3). Rotes cast as written add one free bonus die, like a Specialisation, within the +2 cap.
- Spellcraft replaces the Arcana Adept's Domain; spells count as workings for Adept abilities. Adds Witch Talent and optional Corruption (a double-sided corruption tag at 3 boxes, a Pneuma Scar at 6), Debt and Blood Price costs.
- Optional Modules chapter: blurb, Combining Modules and Sources updated, and Module G included.
- Marked PLAYTEST. Built locally to check layout; PDF not committed (CI rebuilds on `main`).

### Changed — Module C.5 and E.1A: World Turn outcomes and pacing (2026-11-26)

- C.5: World Turns use the Complication die and the core outcomes. A Success with Complication now generates full success Power, not Tag Power only. A Success with Complication or Failure with Complication gives a concrete setback appropriate to the action, resolved narratively; Woe buyoff, mitigation and Resistance don't apply off-screen. A failure generates no Power.
- C.5 pacing guide: a +2 faction now fills a 12-segment Site Truth clock in about 12 World Turns with no relevant asset tag, 8 with one and 6 with two (was 12, 7 and 5). Figures count matching dice as a Critical Success (+1 Power) and discard overflow.
- E.1A: the pacing note and table are recomputed on the same basis, so the +2 row and the C.5 guide agree.
- Not yet built or rendered.

### Fixed — Clean Getaway's free question is situational only (2026-11-22)

- Always Has an Escape Plan, Clean Getaway: the free Discover question covers the pursuers' route, method, or a present opening in the pursuit, and never reveals a weakness tag. A useful opening can be recorded as a Truth.
- Rebuilt core rulebook PDF.

### Changed — Bane applies once per scene (2026-11-22)

- Hunts the Things in the Dark, Bane: the extra Disposition or status tier now applies once per scene, to the first successful exploiting Attack. The weakness's own +1 Power applies as normal, and the free extra Discover rider is unchanged. Offsets weaknesses now supplying Power outside the tag cap.
- Rebuilt core rulebook PDF.

### Changed — Adversaries: Discovered weaknesses supply Power (2026-11-22)

- A Discovered weakness supplies +1 Power to a PC action that exploits it, outside the +2 Tag Power cap and on the same outcomes as Tag Power. Each exploited weakness adds +1. It lasts while the PCs know it and the fiction hasn't changed.
- Rebuilt core rulebook PDF.

### Changed — Adversaries: flat Tag Power and ratings without tags (2026-11-22)

- Adversary ratings no longer include tags: every Rank's Best / Fair / Weak drops by 2, and all eight template cards are updated. The starting-PC benchmark is now +4 (top skill), so versus odds are unchanged.
- Adversaries have a flat Tag Power of 1 wherever the core adds Tag Power: a win gives 2 Power plus margin, Success at a Cost gives 1.
- Suppressing a power tag removes that Tag Power for the scene on actions the tag explained (or switches off the Special it powers).
- A Discovered weakness no longer gives +1 on the roll (see the next entry for its replacement).
- Passive opposition is now 14 + rating, keeping the same Difficulties.
- Rebuilt core rulebook PDF.

### Changed — Module C: faction assets are asset tags (2026-11-21)

- C.8: a faction's obvious and less obvious assets are written as asset tags; together they still set its rating.
- C.5: World Turns use the core outcomes. Each relevant asset tag supplies +1 Power (max +2) and adds nothing to the roll; Success at a Cost gives only Tag Power. Adds a pacing guide for the 12- and 16-segment clocks.
- Rebuilt core rulebook PDF.

### Fixed — Weird Focus scope references use scope names (2026-11-21)

- Made a Bargain With Something Old: Patron's Gift permits Minor and Significant scope, Greater Gift permits up to Spectacular, and Ally Beyond grants a World-shaking favour, matching the Adept scope table instead of Difficulty names. Scope reach is unchanged.
- Rebuilt core rulebook PDF.

### Changed — Adept Ritual feeds Site and Region Truth clocks (2026-11-21)

- Ritual no longer creates Site or Region Truths by itself. For a lasting change, ritual Power buys Advance on that Truth's C.6 clock (12 segments for a Site, 16 for a Region).
- Ritual clock sizes now use the scope names: 4 for Dramatic or lower, 8 for Spectacular, 12 for World-shaking. Ascendant and Borrowed Might (Weird Focus) likewise say World-shaking instead of Heroic-scope.
- Rebuilt core rulebook PDF.

### Changed — Module E: requests succeed with strings on Success at a Cost (2026-11-21)

- E.5: Success at a Cost secures the agreed help whatever the Power, as a stated exception to the core rule that unbought Effects don't happen. Instead of the consequence-or-Woe choice, the faction attaches one string: a favour owed (E.7), a delay that matters, or −1 Standing. Tag Power or Effort can still buy extras.
- Rebuilt core rulebook PDF.

### Added — Module E: lending an asset tag to a PC roll (2026-11-21)

- E.6: at Standing +2 or better, a faction can commit one relevant asset tag to a PC roll it actually supports. It supplies +1 Power, counts toward the PC's +2 Tag Power maximum, and adds nothing to the roll. One lent tag per roll; it can't be combined with other support for the same contribution.
- E.2 and the E.14 table reference updated to match.
- Rebuilt core rulebook PDF.

### Changed — Site and Region Truth clocks enlarged to 12 and 16 segments (2026-11-21)

- Site Truth changes now take 12-segment clocks and Region Truth changes 16, for factions and PCs alike (C.5, C.6, C.7, D.5, E.1a, E.2, E.10). Offsets faster pacing from faction asset-tag Power.
- E.10 clock table gains a 16-segment tier; 8 segments now covers complex undertakings that create no lasting Truth.
- Reed Quay ferry-rights project is now 12 segments; the starting-cluster pacing table shows turns to fill 12 and 16.
- Core §2.7 notes the 16-segment Region Truth clock as a prescribed size.
- Rebuilt core rulebook PDF.

### Changed — Module E: faction asset tags and Tag Power (2026-11-21)

- Faction assets are now asset tags: each relevant tag supplies +1 Power (max +2) to the faction's own rolls and adds nothing to the roll (E.1, E.2, E.14).
- World Turn outcomes follow the core: Success gives Tag Power + 1 (+1 per full 3 over), Success at a Cost gives Tag Power + 0 plus a setback, Failure gives no Power; obstruction Power includes Tag Power (E.10).
- PC requests (E.5): help is a bought Effect with its price agreed before rolling; it is secured only if Power covers the price.
- Reed Quay example gains asset tags and a recomputed World Turn; starting-cluster pacing table recomputed for 0, 1 and 2 tags.
- Rebuilt core rulebook PDF.

### Changed — Tag Power, tracked outcomes and contextual tags (2026-11-21)

- Core Rules §2.1: declare the goal and agree its Effect requirement before rolling. Tags no longer modify the roll; Skill, statuses, Situational Conditions and named fixed modifiers do.
- Core Rules §2.5 and §5: each relevant tag supplies +1 Power (max +2 per action). Success gives Tag Power + 1 (+1 per full 3 over); Success at a Cost gives Tag Power + 0; Failure gives no Power. Purchased Effects are the action's result: success doesn't grant the declared goal by itself, and a consequence can't cancel an Effect already bought.
- Core Rules §3.4, §4, Descriptors, Focuses, Playbooks: power and weakness tags merge into single contextual tags that can supply Power or be compelled. Descriptors give 2 tags, Focuses 3. Refusing a compel still costs 1 Tychē. Burning is unchanged.
- Core Rules §6 Scars: a Scar is a lasting tag that supplies no Power and adds no roll penalty; it can still be compelled.
- Core Rules §10.5, §10.7, §10.10: versus winners add Tag Power; independent Success at a Cost gains Tag Power + 0; action tags such as +1 Attack supply 1 Tag Power to the named action.
- Example of play, Quick Reference, generic character sheet, Modules A, B, C.7, D and F, Advancement and Design Notes updated to match. Module B Checks use a self-imposed −1 fixed modifier justified by a tag or Scar.
- Not changed in this pass: adversary tags and their Discover and compel rules, Module E's World Turn outcomes, and the Testament of Dust setting book.

### Changed — Core pass 6: simplicity, flow and dynamic references (2026-11-20)

- Whole core book: editorial pass for simplicity and flow. Truths are Title Case and Situational Conditions lower-case italics; the visible playtest marker is "(Playtest Value)"; references read "Core Rules §"; contractions in §10 and the Adversaries chapter.
- Repeated rules now have one home: ★/Capstone/Veteran (Generic Playbooks §1.2, Core Rules §12.2), protected payments (§10.7), Running Dry (§6.1), NPC pools (§10.14). §10.15 Order of Resolution is grouped into Setup, Each Volley and Ending.
- Adversaries: new §7 Special Rulings (old §§6.10--6.24); Templates is §8, Boss Phases §9, Quick Checklist §10. §6.3 lists differences from the core. Testament of Dust references updated.
- Typst dynamic references: numbered headings carry labels and 557 § references use `@label`. A `show ref` rule in `common.typ` renders them; `web/build_html.py` resolves them to links (6 new tests). `CONTRIBUTING.md` explains the convention.
- Optional Modules: source credits move from headings to a Sources paragraph in Combining Modules; D.6a becomes D.7 and D.7 becomes D.8. The credits page adds Situations for Tabletop Roleplaying and corrects :Otherscape.
- Terms: "finishing procedure" throughout the core book; Weaken's cost cell names each price; Module B's Sick clears with Medicine vs. Hard 18.
- PLAYTEST rulings: milestones and major milestones are defined in §12, and Module D's project milestones become clock stages; "refused compels" leaves the §9.2 Woe list (the §2.4 Tychē cost stands); a Woe-bought die costs 1 Woe for the first and 2 for the second (§2.4, Quick Reference, character sheets); §2.1 says fixed modifiers such as Impede −3 and _sick_ −1 apply outside the two slots; Grind conditions become Grind hardships in the core book.
- Review notes: `docs/design/Rules Audit/simplicity-flow/core-rules-pass6-notes.md`.

### Changed — Truths and Conditions review decisions (2026-11-20)

- Core Rules §5, §10.6 and the Quick Reference: Create buys a Situational Condition at 2 Power per rating (was 1), and Weaken reduces one at 2 Power per rating. Weaken on a status tier or tag Suppress stays at 1 Power.
- Core Rules §5.2: building on the same circumstance sets a Condition one rating above the higher, never above 6. When a harmful Condition first reaches 6, the GM gains one free fitting consequence or a matching Truth that lasts as long as the Condition, whichever is more narratively appropriate, without spending Woe.
- Core Rules §5.3: the example table splits Obstructed into Concealed (helpful) and Obstructed (harmful).
- Core Rules §10.8: Floor Collapse now costs 2 Power, the same as Make a Hazard and a normal Truth.
- Modules A, B, D and E and the example of play: converted ratings drop to 2 per old Truth rank (relationship Conditions 4/2/—/2/4; strategic advantages 2 and 4; Poor Rest, Well Appointed, Short-Handed and terrain 2; Dim Lighting 2). Module A's cypher examples are recalculated, and the Phase key gains a Create (*unseen entry*) Effect. Module C.1's Condition example is now *Martial law*.
- Generic Playbooks and Focuses: Briefing costs 1 Power less than a normal Condition (minimum 1), and Analyze's discount now also covers Conditions. Jury-Rig, Lost Knowledge and Quick Change can create a helpful rating-1 Condition instead of their Truth. Rig the Field can add a rating-2 Condition to one of its Truths. Cheap Shot inflicts a tier-1 Personal status. Weather Sense lets you set the weather Condition's rating, 1 to 4. Trick Shot, Hunter's Eye, Infiltrator and Pathfinder drop their "doesn't bypass a Truth" or impossible-shot limits, which §8.5 already covers.
- Adversaries §6: Shape the Ground can create a harmful rating-1 Condition instead of a Truth.
- Kept after review: ±6 per modifier slot, the 1-per-scene danger Woe cap, the 2-point Truth limits, the 140-page length, and Shadow-Born, Silver Tongue, Many Faces, Belongs Anywhere, Back Door, Contingency, Rank, Cartographer, Master Key, Living Archive and Lockdown as written.
- All 22 open items in `docs/design/truths-conditions-review-flags.md` are now marked Decided.
- Generic Focuses §8: the Regeneration name gets soft hyphens so it no longer runs into the Effect column.
- Table overflow fixes: soft hyphens in Module C's *Underground ways* and in Cartographer and Discoverer (Generic Focuses §7, replacing the hard hyphen in Carto-grapher), and a wider d12 column in Module D's stay-event table.

### Changed — Four-field ability review decisions (2026-11-20)

- Generic Playbooks and Focuses: the 31 open questions from the four-field pass are settled, as listed in the Decisions table of `docs/design/four-field-ability-review-flags.md`. Changes include Briefing (a *Briefed* Situational Condition at 1 Power less per rating), Ward (depleting *warded-X*), Ritual (4-segment clocks for lower workings; cost once, Backlash every roll), Domain in the four-field format, Miracle Worker (ends Dying and erases the tier-6 Scar), Disarming (usable mid-fight at one step harder) and limits or clarifications for the rest.
- Core Rules §10.6, the Furcifer note and Bane no longer mention staking, a Frontier term.
- `web/common.typ` gains an `ability()` stand-in so the web edition builds with the four-field abilities.

### Changed — Unranked Truths, Personal statuses and Situational Conditions (2026-11-20)

- Core Rules §8: Truths have no rank and no modifier. A Truth is a permission, prohibition, requirement, danger or world fact at Scene, Site, Region or Campaign scale, checked before Difficulty (§8.1). Creating one costs 2 Power, 2 Weal or 2 Woe.
- Core Rules §5.1--5.3: statuses on a person are Personal statuses (tiers 1--6). External numerical circumstances are Situational Conditions (ratings 1--6, 1 Power per rating), with the highest helpful and highest harmful applying to a roll and no stacking. Prepared, Supported, Trusted and Discredited move to the Condition examples; Obstructed is added.
- Core Rules §2.1, §2.4, §9, §10 and the Quick Reference: roll modifiers come from one status slot and one Condition slot; dangerous-circumstance Woe is capped at 1 per scene; Floor Collapse and Make a Hazard create dangerous Truths; Maneuver and supplementary Create rows list both purchases.
- Modules A--F and the adversaries chapter: former ranked Truths become Situational Conditions (at 3 per old rank) or unranked Truths, including Module E relationship Conditions, Module D Poor Rest, Well Appointed and Short-Handed, and Lockdown's Sealed Doors.
- Generic Playbooks and Focuses: Infiltrator, Silver Tongue, Many Faces, Pathfinder, Hunter's Eye, Weather Sense, Shadow-Born, Trick Shot, Back Door, Contingency and Belongs Anywhere are reworded for the new rules.
- Open questions are listed in `docs/design/truths-conditions-review-flags.md`.

### Changed — Four-field abilities, double-edged Descriptors and temporary-fact records (2026-11-19)

- Generic Playbooks §3--8 and Generic Focuses §3--8: all 54 playbook abilities and 120 Focus abilities now use the four-field format Trigger, Cost, Benefit, Limit, through a new `ability()` helper in `common.typ`. Generic Playbooks §1.2 explains the fields; Generic Focuses §1.3 applies them. Editorial only: costs, benefits, timing, frequency and exclusions are unchanged. Menacing's flee, surrender or freeze response now states its ending condition, and Legend of the Field's "while you stand" now reads "while you remain an active participant in the conflict".
- Generic Descriptors §1 and §3: each Descriptor has an identity line linking its power tag and weakness tag as two sides of one identity. Tags, compels and Tychē awards are unchanged; the line has no mechanical effect.
- Core Rules §5, §5.1, §5.2, §8 and §10.6, and the Quick Reference: temporary mechanical facts (statuses, Truths, Gain Position and similar benefits) are recorded as Name --- category/rating --- scope --- ending condition. The existing recording examples use the new order. Categories and mechanics are unchanged.
- Core Rules §12.3: the session-end Belief review asks "Which conviction did events reinforce, complicate, or overturn?" It is a reflection prompt with no XP or Tychē award.
- Remaining Momentum references in the README, CONTRIBUTING and the core `drafts/` folder now read Weal. The 2d20 comparison in Core Rules design notes keeps "Momentum (here called Weal)".
- Open questions found during the pass are listed in `docs/design/four-field-ability-review-flags.md`.

### Added — Core rulebook web edition workflow (2026-11-15)

- New `web/` build converts the core rulebook Typst source to one HTML page per chapter with Pandoc 3.7.0.2: `web/build_html.py`, the filter `web/rulebook.lua`, and web stand-ins for `common.typ` and `adversaries-common.typ` that keep text, tables, sidebars, stat blocks, playbook art and art-placeholder briefs while dropping print layout. Chapter order comes from the root rulebook's `#include` lines.
- New workflow `.github/workflows/build-core-html.yml` runs on core source or `web/` changes to `main`, uploads the HTML as an artifact and opens or updates a pull request in `SkroxiousDM/SkroxiousDM` replacing `rules/core/`. It needs the `SITE_PUSH_TOKEN` repository secret. No rules text changed.

### Changed — Frontier sunlight and restricted staking (2026-11-08)

- Sun-Sick now caps ordinary gains/stacking at 5, where collapse causes Taken Out without a Scar or Dying. Full-day exposure at 5 advances to 6: dhampirs use core Sōma Scar limits and Dying only with lethal stakes; removal from harmful sunlight stabilises, and recovery below 6 after exposure ends clears the sunlight-caused clock, not the Scar. Separate injuries retain their consequences. Vampires instead suffer automatic sunlight destruction without a roll or Dying clock (`e6e38d14b8d040ffc2cceb71aacd662018dc818e`).
- Awaken the Blood's physical-status ceiling expressly permits that full-day Sun-Sick progression, without changing its other benefits or costs (`03f7400a59cc07edc7b6232325b324271b30d2df`).
- Staking remains an untiered condition, not a killing method. Its restricted equivalence meets sustained fire's broken/tier-5 prerequisite and supplies −15 to subsequent killing-strike Difficulty, or the reduction from a higher actual negative status instead, never both; eligible ability reductions remain additional. No other status-tier, Blood Debt, recovery or ability-trigger equivalence, automatic strike or destruction is granted. Extra stakes add no benefit; removal ends the condition and equivalences, not actual statuses or settled outcomes (`45485c2fab28400458cb97de86ec55fc3b272c67`).
- The sunlight killing-method table and killing-strike staking cross-reference were reconciled (`20d4880ad9c0115ecde2c38e54dc67e57dd95491`, `7b1734d6ebfef22d6c770739caf484af667c8ca9`). Frontier sheet summaries (`d43b314e636ecdce804e90524a7132eeec755d77`), Vampire Kind Hard to Kill/Blood Debt summaries (`36d736f093eeaf6fa47fd7fc98a48d3b48e41eb8`) and the setting Quick Reference (`70caa3b80fc8e43824d213e143eef60f0c23f516`) now record the scoped rules.
- Phase 1 decisions and the implementation tracker now distinguish these implemented selections from broader pending compatibility work. Earlier dated entries and linked changelog history are preserved. This is unreleased source/documentation work present on main, not Phase 1 completion or a published release. Automated PDF-update commits exist, but workflow/build diagnostics, PDF contents, rendered sheet/Quick Reference fit, balance and playtesting have not been verified by this reconciliation.

### Changed — Adversaries procedures and Frontier setting neutrality (2026-11-07)

- Adversaries Boss Phases now use explicit fixed designation, Rank-based Special allocation, fixed shared-Disposition thresholds, final eligible end-of-volley checks and next-volley benefits. Desperate rating precedence, participation, suspension and lawful-return boundaries are explicit. Related summaries now follow settled core versus doubles/Woe, Power-spending, simultaneous setup-defeat and reinforcement recovery/compromise rules (`fef2b6f9f2d89ebe6dc5f38c8f5746b05ff484de`).
- The core Adversaries chapter was split first into two source files (`e5700156c7bffa1c4285392c38b673f8a50f67cc`), then into three (`b833e4097d81ec9b45a1a15e2cfa288478965816`). The original filename remains the entry point; it passes the statblock helper explicitly to part two, which loads part three. Existing section numbers and reading order are retained. Split-source preservation and committed file hashes were checked; this is not rendered-layout validation.
- Last Stand (§6.10) costs 2 Woe and postpones eligible defeat for exactly one final volley for both sides under normal scripting and rotation. Pending defeat cannot be rescued through Disposition recovery or reinforcement Grit. Extensions cannot chain, refresh exchange-limited abilities or activate a new phase.
- Fail-safe (§6.11) remains a separate 3-Woe final-defeat compromise effect. An eligible active Guardian detonates after any Last Stand extension and before finishing procedures, assigning burned-3 to PCs within established reach and destroying the Guardian. The compromise injuries are settled afterward, without early application to lower finishing Difficulty, an automatic compromise-grade increase or duplicate injury credit.
- Deferred Special injuries (§6.12) resolve separately paid applications in trigger order after the final outcome and permitted finishing procedures, regardless of victory, defeat, mutual defeat or concession. Pending records are not active statuses. Eligible Resistance/reduction precedes stacking; remaining injuries may subsequently receive eligible one-time compromise credit. Feed and Shock Field were integrated in `b833e4097d81ec9b45a1a15e2cfa288478965816`; Venom / Infection was reconciled in `6f9a68307a1f2d98fc950cb9b2077a64e15a8467`, with no second application from compromise and poison progression only once inflicted.
- Vampire construction exceptions, the Vampire Kind package and its Specials, and retainer-clan Shadow-meld/Beast Form were relocated from core Adversaries to `docs/TestamentOfDust/tod-adversaries.typ`, Frontier Rules §16 (`ad6680cdadde890d9e73c48b9fd9dca53076976f`). The new fragment is included once through the existing Frontier Rules assembly. Core retains the generic procedures and setting-supplied Kind boundaries. Feed retains its deferred Bled-2, outside-conflict effect and recovery when used; listed costs, tiers and Grit accounting are preserved.
- Frontier Playbooks now explicitly replace the corresponding six generic playbooks rather than adding parallel choices. Mutant, Cyborg Hunter and Warden remain additional Frontier options. Generic references do not grant access to the replaced ability lists (`ba1e55f54e71bccfed1162e0702e539cd7565986`).
- Phase 1 decision 9 and its implementation tracker now allow Walks Between Worlds in Testament of Dust under its technological interpretation, superseding the earlier exclusion. The Focus's mechanics and active setting-source eligibility were not changed (`a3e61c5c397ba226b398c29bdc704e3c806dfbcb`).
- Implementation records were reconciled for the Adversaries procedures in `d785d18402396c4702e739df3a18b8d5fd1b2eb6`. This entry and the accompanying tracker follow-up record the later setting-neutrality work without marking Phase 1 complete.
- These are scoped changes on `draft/conflict-system-rewrite`, not a merged or built release. Descriptor-reference and broader active-source/setting sweeps, remaining summary reconciliation, encounter calibration, compilation, PDF rebuilding, layout verification and playtesting remain pending.

### Changed — Scripted conflict implementation and compatibility reconciliation (2026-11-07)
- **Core Rules §10:** integrated the scripted-conflict rewrite and shared procedures in active Typst source (`ff43f679ca56a3ff53af183b8f0190529671af4c`). Current setup is floor((2d12 + Disposition skill + highest Edge in its pool) / 3), then +1 per eligible helper and flat modifiers at full value, minimum 1 before opposing Superiority. Superiority alone may reduce the result to 0. This supersedes the 2026-10-18 second-halving formula and minimum-1 Superiority wording below; those entries remain historical records. Shared Disposition is not health and has no individual shares or spill-over.
- **Batch 51, Core Rules §§2, 5 and 10:** setup Help is free and committed before the leader rolls, without an ordinary Help die or duplicate free-Help benefit. Versus tests compare totals even for exceptional doubles; winning double 12s add +2 Power instead of the ordinary +1 critical, while successful double 1s retain their complication. Versus losses, ties and trumped actions generate no ordinary-failure Woe; independent failure and separately triggered complications/costs retain their treatment (`b5b1827d42f6fad7b008d2ef7c222b0c46edf8f1`, `f9c2ca265b6231843854ca1ef6c95d46c6bb6c4f`).
- **Effects and conflict spending:** action-specific supplementary permissions and purchase limits now govern mixed spending. No primary purchase is mandatory; ordinary Attack/Feint loss requires at least 1 committed Power, with the +1 base loss once per action. Winning versus prevents the opposed normal effect even when all Power funds permitted supplementary Effects. Disrupt, Advance, Weaken and Extra Feat cannot bypass committed scripts, disputed objectives or protected payments. Status permission, Power and Disposition loss remain distinct.
- **Source assembly:** `chapter-2.10-conflict-system.typ` contains the introduction and §§10.1–10.7 and includes `chapter-2.10-conflict-system-aftermath.typ` for §§10.8–10.16. Area Effects and Interpose remain in their separate source at §§10.17–10.18. The split does not renumber sections or require a duplicate parent include (`b5b1827d42f6fad7b008d2ef7c222b0c46edf8f1`).
- **Batch 52, Generic Playbooks §4.1 Furcifer:** Opportunist and Deadly Precision share a participant-specific opening from relevant unawareness or pending Impede, checked before resolution. Opportunist grants +1 permitted Power once on success. Deadly Precision chooses +1 ordinary Attack Disposition loss with committed Power, or one qualifying single-target status purchase at half purchased tier rounded up; no Feint benefit, new status permission or discount to a shared area-status purchase. Stacking, automatic-success timing and finishing exclusions are explicit; the combined offensive increase remains unplaytested (`ca671c6a1e27c4a433cd9209e13a69658ec527c8`).
- **Named ability replacements:** Second Wind/Command (`50b06b39b200c16856299d659c0d4baeb8a6a770`), Smooth Recovery (`8583a3131ea8aaac96a3421c1631cc406ddff5d0`), withdrawal/evasion/escape (`b0c2c252c5770e1deff6f47f44ee865001f9ff77`), entry/identity/Taken Out interventions (`91464fd6d937fb59bf0b69a789bf3556f3807bc7`), and Borrowed Might/Ward the Threshold/The Reveal/Immunity (`76e59ce5762752b515640d2aabbbbbed7dc3cd26`) have scoped source replacements. These named exceptions are not blanket overrides for other abilities or creature finishing procedures.
- **Summaries and records:** core Quick Reference reconciled with Batches 51–52 (`ec778fc22c48789df1245cf828352835c2ec4a37`); compatibility ledger extended (`ceea15187019ba2d9ed34f9d5effd49e27945b0f`); dated ability audit and drafts README reconciled while preserving historical findings (`630f5367ab9eb56fa9fe08663a9a25c451299137`); Batch 51 decision status corrected (`41b8a5dfafc36b84c17d95a21ff313813b4f2ed2`). The ledger retains the detailed batches 13–49 compatibility record; this entry does not certify every affected source or repeat every historical clarification.
- These are integrations on `draft/conflict-system-rewrite`, not a merged or built release. Remaining reference/shared-guidance and setting checks, active-source sweeps, numerical recalibration, Typst compilation, PDF rebuilds, layout inspection and playtesting remain pending. Existing Legacy retirement, Bled and killing-strike records below remain in force; unrelated deferred rulings are not resolved by this reconciliation.

### Earlier entries

- [Earlier Unreleased entries and version 0.1.0](changelog/history-through-2026-10-30.md)

The linked Unreleased entries remain unreleased. This documentation split does not publish a release, change a rule or mark an audit complete. New Unreleased entries belong in this file above these history links. Existing dated entries retain their historical checkpoint wording.
