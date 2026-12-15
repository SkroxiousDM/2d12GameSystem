# Contributing to the 2d12 System

This repository is the working source for **The 2d12 System** core rulebook and its settings. Errata, playtest reports, suggestions and pull requests are welcome.

Read the [README](README.md) first for the layout, the books and how to build them.

Contributors and AI editors must also follow the [Contributor and AI editorial style guide](STYLE-GUIDE.md) for the whole system's plain, table-facing voice, Canadian English, terminology, mechanical fidelity and notation. Personal statuses use explicit signed values with a space after the name: *warded +2* and *wounded −2*. The negative sign is a true minus sign (`−`, U+2212), not a hyphen. Signed notation does not override a status's specific rules or grant a roll modifier by itself.

## Where Things Live

Each book is split into chapter and section files. The top-level `.typ` file of each book is only the build entry point: it sets up the document and `#include`s the parts in order. Edit the part file that holds the text, not the entry point, unless you're adding, removing or reordering parts.

| You want to change | Edit this |
|---|---|
| Core rules (§2.1–2.14) | `docs/2d12System/chapter-2.*.typ` (for example, `chapter-2.10-conflict-system.typ`) |
| An Optional Module | `docs/2d12System/chapter-3-module-<letter>-<name>.typ` (see [Optional Modules](#optional-modules)) |
| Generic Descriptors, Playbooks or Focuses | `docs/2d12System/chapter-4-descriptors.typ`, `chapter-5*.typ`, `chapter-6*.typ` |
| Adversaries | `docs/2d12System/chapter-adversaries*.typ` and `adversaries-common.typ` |
| Appendix C, Printable Game Aids (character sheet, player quick reference sheets, blank adversary cards) | `docs/2d12System/chapter-9-appendix-c-printable-game-aids.typ`; the sheets themselves are `generic-character-sheet-pages.typ`, `qr-sheet-*.typ` and `blank-adversary-card.typ` |
| The core Quick Reference or Glossary | `docs/2d12System/chapter-7-appendix-a-quick-reference.typ`, `chapter-8-appendix-b-glossary.typ` |
| Shared core helpers | `docs/2d12System/common.typ` |
| The core print edition (greyscale, duplex margins) | `print-mode` in `docs/2d12System/common.typ` and `scripts/build-print-pdf.sh` |
| The generic character sheet | `docs/2d12System/generic-character-sheet.typ` |
| Frontier rules, Descriptors, Playbooks or Focuses, the Frontier Quick Reference | `docs/TestamentOfDust/tod-*.typ` (entry point `testament-of-dust-v2-setting-book.typ`) |
| The Testament of Dust character sheet | `docs/TestamentOfDust/2d12-character-sheet-v2.typ` and `tod-character-sheet-page.typ` |
| Aetas Obscura | Markdown files in `docs/AetasObscura/` (setting book drafts in `docs/AetasObscura/setting-book/`) |
| Acheron | Markdown files in `docs/Acheron/`, starting from its `README.md` |
| One-shot adventures | One folder per adventure in `docs/OneShots/`, such as `docs/OneShots/saltwell-levy/` |
| Playtest reports, calibration cards, session templates | `docs/playtest/` |
| The combat simulation engine | `docs/playtest/engine_v2/` (the older `engine/` is kept for comparison) |
| The playtester's primer and bug tracker link | `docs/Playtest tools.md` |
| Design reasoning and rulings | A new or existing file in `docs/design/` (audit work in `docs/design/Rules Audit/`) |
| Early core drafts and ideas | `docs/2d12System/drafts/` |
| The web edition of the core rulebook | `web/` (see [What CI does](#what-ci-does)) |

**Which book does a rule belong in?** If it works in any genre, it goes in the core rulebook. If it names Frontier things (vampires, dhampirs, the Bled, old-world works, Frontier skills), it goes in the setting book. The core rulebook mustn't refer to any specific setting. Talk about "setting rules" or "creature rank" in general terms instead.

**Don't edit** anything in `docs/Archive/`. They're kept for history only. **Don't edit** `pdf/` by hand either: CI writes it.

## Reporting an Issue

Open a GitHub Issue with:

- **Book, chapter and section**, e.g. `The 2d12 System, Core Rules §10.6` or `Testament of Dust, Frontier Rules §5.2`.
- **The text** that's a problem: quote the sentence or table row.
- **What's wrong**: a typo, contradiction, missing definition, broken cross-reference, unbalanced mechanic or unclear wording.
- **A suggested fix**, if you have one.

For balance concerns, describe the playtest: the characters, the opposition, what happened and what felt wrong.

## Submitting a Change

All changes reach `main` through a pull request. Direct pushes, force-pushes and deleting `main` aren't allowed. The ruleset is in [`branch-rulesets/PRs and commits.json`](branch-rulesets/PRs%20and%20commits.json).

1. **Branch** off an up-to-date `main` with a topic branch: `fix/core-10-6-feint-wording`, `feat/tod-new-focus`, `docs/readme`.
2. **Edit** the Typst or Markdown source, not the PDF.
3. **Check the layout locally** for any book you changed (see [Building the PDFs](README.md#building-the-pdfs)) with the correct fonts installed. Look at the affected pages for overflow, clipped text and broken tables. **Don't commit the PDF.** CI rebuilds it after the merge (see [What CI does](#what-ci-does)).
4. **Update the CHANGELOG** (see below).
5. **Commit** using conventional commit messages (see below). In a pass that changes several files, make **one commit per changed file**, so each file's change can be reviewed and reverted on its own.
6. **Open a pull request** into `main`. Say what changed and why, list the sections you touched, and link the related Issue.
7. **Review.** A PR needs **two approving reviews**. Approval must come after the last push, and a new push dismisses earlier approvals.

Keep each PR to one topic. If a change touches both books, such as a core rule that the Frontier text also restates, update both books in the same PR.

### What CI does

When a PR merges, GitHub Actions on `main` rebuilds the books with Typst 0.15.0 and the EB Garamond and Source Sans 3 fonts:

| Workflow | Output |
|---|---|
| Build core rulebook | `pdf/the-2d12-system-v2-core-rulebook.pdf` |
| Build core rulebook print edition | `pdf/the-2d12-system-v2-core-rulebook-print.pdf` (US Letter) and `pdf/the-2d12-system-v2-core-rulebook-print-a4.pdf` |
| Build generic character sheet | `pdf/generic-character-sheet.pdf` |
| Build Testament of Dust setting book | `pdf/testament-of-dust-v2-setting-book.pdf` |
| Build Testament of Dust character sheet | `pdf/2d12-character-sheet-v2.pdf` |
| Build player quick reference sheets | `pdf/qr-sheet-core-resolution.pdf` and `pdf/qr-sheet-conflicts.pdf` |
| Build core rulebook web edition | HTML of the core rulebook, sent as a PR to `rules/core/` in [SkroxiousDM/SkroxiousDM](https://github.com/SkroxiousDM/SkroxiousDM) |

Each PDF workflow commits its PDF straight to `main` as `docs: update … PDF [skip ci]`. Those bot commits are expected; don't revert them or copy them into your branch. If a build fails, its log and the PDF are kept as a workflow artifact for a short time. Fix the source in a new PR.

The web edition only runs when `docs/2d12System/` or `web/` changes. It runs the tests in `web/` first, so keep them passing if you change `web/build_html.py`.

### Optional Modules

Optional Modules live in the core rulebook, one file per module: `docs/2d12System/chapter-3-module-<letter>-<name>.typ`, such as `chapter-3-module-g-spellcraft.typ`. A large module can split its sections into extra files (`chapter-3-module-e.7-favours.typ`).

When you add a module:

- Take the next free letter. Modules A–H are in use.
- Include it in order in `chapter-3-optional-modules.typ`. In the same PR, update that chapter's blurb (the module count and list), **Combining Modules** (what it replaces, needs or links to) and **Sources** (what it adapts and from whom).
- Keep a module's rules inside the module. If it adds a danger, cost or condition, define it in the module rather than adding it to core tables, and say which core rules it overrides.
- Mark untested numbers **PLAYTEST** and list the open rulings.
- Put review or design notes in `docs/design/`, and link them from the CHANGELOG entry.
- Draft a new module on its own `feat/core-module-<letter>-<name>` branch, and open a PR when it's ready for review.

Every module gets its own CHANGELOG entry, `### Added — Module <letter>: <Name> (YYYY-MM-DD)`, that says what the module does, what it needs or replaces, the chapter changes, what is marked PLAYTEST and where the notes are. Later changes to a module get their own `Changed` or `Fixed` entry that names the module and section (`Module G.3`).

### AI editors

AI editors follow these extra rules as well as the style guide:

- **Agree the scope first.** Confirm which files and sections a pass will touch before editing.
- **Get approval before changing the repository.** Show the proposed change, then wait for approval before you commit, push or open a PR.
- **Decide open design flags one at a time** with the maintainer. Don't settle several at once or invent a ruling to fill a gap.
- **One commit per changed file** in a pass that changes several files, as in step 5 above.

### Commit messages

Every commit message must follow [Conventional Commits](https://www.conventionalcommits.org/):

```
<type>(<optional scope>)<optional !>: <description>
```

Allowed types: `build`, `chore`, `ci`, `docs`, `feat`, `fix`, `perf`, `refactor`, `revert`, `style`, `test`.

Use these scopes so the history stays readable:

| Scope     | For                                       |
| --------- | ----------------------------------------- |
| `core`    | The 2d12 System core rulebook             |
| `tod`     | Testament of Dust setting book            |
| `sheet`   | Character sheet                           |
| `aetas`   | Aetas Obscura                             |
| `acheron` | Acheron                                   |
| `oneshot` | One-shot adventures in `docs/OneShots/`   |
| `playtest`| Playtest reports, cards, tools and engine |
| `web`     | The core rulebook web edition (`web/`)    |
| `ci`      | GitHub Actions workflows                  |
| `repo`    | README, CONTRIBUTING, rulesets, structure |

For an Optional Module, use `core` and name the module in the description, such as `feat(core): add Module H True Names`.

How to choose a type for rules work:

- `feat`: a new rule, ability, Focus, Playbook or chapter.
- `fix`: errata, such as a typo, contradiction or broken cross-reference.
- `refactor`: a rewrite or renumbering that doesn't change how the game plays.
- `style`: layout, fonts, colours or art placement only.
- `docs`: repository documentation, design notes or playtest reports.
- `build`: build scripts or tooling. Regenerated PDFs come from CI, so you won't normally commit them yourself.

Add `!` for a change that breaks existing characters or cross-references, such as renumbered sections or a changed pool formula.

Examples:

```
feat(core): Attack and Feint remove committed Power + 1 Disposition
fix(tod): correct Hard to Kill reference to Frontier Rules §5.2
refactor(core)!: renumber Core Rules §10.3–10.14
docs(repo): rewrite README for the split books
feat(acheron): add bestiary
fix(oneshot): correct a Saltwell Levy cross-reference
test(playtest): add seeded batch for Collectors rotation
```

### Changelog

Add an entry under `## [Unreleased]` in [`CHANGELOG.md`](CHANGELOG.md). Use a heading in the form `### Added|Changed|Fixed|Removed — Short title (YYYY-MM-DD)`. Name the book and sections, and say what changed. Put the newest entry at the top.

## Style Conventions

Use [STYLE-GUIDE.md](STYLE-GUIDE.md) for editorial voice and signed personal status notation. The source-specific conventions below still apply. Flag terminology or spelling conflicts for review rather than silently renaming mechanics.

### Rules text

- **House names, always.** Use **Sōma, Mētis, Psychē, Pneuma** for the pools, plus **Tychē Points**, **Woe** and **Weal**. Use the playbook names **Bellator, Furcifer, Savant, Interlocutor, Explorator, Adept**. Never use the working names (Vitality, Threat, Fate, Bruiser...) except in the terminology tables.
- **Cross-references** give a chapter name and section, not a chapter number: `Core Rules §6.3`, `Generic Focuses §9.2`, `Frontier Rules §5.2`. A bare `§6` means the same chapter. Chapter numbers differ between books, so never write "Chapter II".
- **Notation:** ★ Major (costs 1 Refresh), ◆ Capstone, ◈ Weird. Tags in italics (`#emph[marks on my throat]`); personal statuses in italics with explicit signed values (`#emph[warded +2]`, `#emph[wounded −2]`); Difficulty by name and target (`Standard 15`). Use a space before the signed value and a true minus sign (`−`, U+2212) for negative values. Preserve each status's specific rules.
- **Tone:** rules are short and procedural. Flavour can be more literary, but it should still be brief and help at the table.
- **Canadian spelling** (the documents set `region: "CA"`): stabilise, armour, colour.

### Typst

- Each book is multi-file, using `#include` to bring in each chapter and section. Use the existing helpers (`#chapter`, `#sidebar`, `#playbook-art-side`, `#figure(table(...))`) instead of formatting by hand.
- Set new chapters with `#chapter(title, blurb, epigraph: ...)` so they get a divider page and a table-of-contents entry.
- Use `--` and `---` for en and em dashes, as the existing source does. These are punctuation, not substitutes for the true minus sign in personal status notation.
- **Core rulebook cross-references are Typst references.** Each numbered heading keeps its number in the text and carries a label: `=== 7.1 Last Stand <adv-last-stand>`. Write `@adv-last-stand` and the book prints "§7.1" as a link. Write a range as `@a[§§]--@b[]` ("§§7.1–7.3") and a span as `@a[§]--@b[]` ("§10.2–10.3"); `@b[]` drops the sign. Put the chapter name in front as usual: `Core Rules @core-setup`. When you renumber a section, change only its heading. Setting books and the character sheet are separate documents, so their core references stay plain text.
- Art goes in the book's own `art/` folder. Commit both the `.png` original and the `.jpg` used in the book.

### File size and splitting large files

Aim to keep individual editable text and source files **smaller than 28 KB (28,000 bytes)**. This is a recommendation, not a hard limit or a condition of accepting a contribution. Prefer clear, coherent sections over arbitrary splits; existing larger files can be split incrementally when practical. This target does not apply to generated PDFs or binary assets such as artwork.

- Split large files at logical boundaries, such as chapters, sections, groups of related rules, or individual playbooks. If a chapter is still too large, divide it into coherent subsections rather than equal-sized chunks.
- Keep tables, procedures, examples and closely related rules together where practical. Avoid fragments that require constant switching between files to understand a rule.
- Use descriptive filenames and organise the parts in the relevant book's folder. Keep the existing top-level book file as the build entry point, using `#include` to assemble the parts in the intended order. For other text formats, provide an index or links that make the reading order clear.
- Preserve heading hierarchy, labels, cross-references and shared helper definitions. Update affected include/import paths, relative asset paths and documentation links when moving content.
- Keep a structural split separate from changes to rules or wording where practical, so reviewers can distinguish moved text from substantive edits.
- After splitting Typst files, rebuild the affected book and check that content order, numbering, references, tables and layout remain correct. Check text-file sizes in bytes rather than character counts.

#### Procedure for splitting a file

Use this procedure when a file you're editing is over 28,000 bytes. Do the split in its own PR, before or after any rules or wording changes, never in the same PR.

1. **Find large files.** Measure in bytes, not characters. This skips `.git` and `docs/Archive/`:

   ```sh
   find . -path ./.git -prune -o -path ./docs/Archive -prune -o \
     -type f \( -name '*.typ' -o -name '*.md' -o -name '*.py' \) \
     -size +28000c -printf '%s %p\n' | sort -rn
   ```

2. **Open an Issue** that names the file, its size, and the split points you propose. One file per Issue and per PR.
3. **Plan the split points.** Split at headings: a chapter, a numbered section (`10.8`), a lettered module section (`E.7`) or one Playbook. Give each part a heading that already exists. If a part would still be over 28,000 bytes, split it again at its next heading level. Don't split inside a table, a procedure, an example or a sidebar.
4. **Name the parts** after the parent file plus the section number and a short name, in lowercase with hyphens:
   - `chapter-2.10-conflict-system.typ` → `chapter-2.10-conflict-system-aftermath.typ`
   - `chapter-3-module-e-factions.typ` → `chapter-3-module-e.7-favours.typ`
   - `aetas_obscura_setting_bible.md` → a folder `aetas-obscura-setting-bible/` with `01-…md`, `02-…md` and so on.
5. **Make a baseline build** of the book from `main` before you change anything (see [Building the PDFs](README.md#building-the-pdfs)). Save the PDF as `before.pdf` outside the repository. Skip this step for Markdown.
6. **Create each part file.**
   - Typst: start it with the same `#import` line as the parent (`#import "common.typ": *`, or `"tod-common.typ"` in Testament of Dust). If the moved text sat inside `#columns(...)[ … ]` or another wrapper, repeat that wrapper in the part.
   - Move the text **unchanged**: same headings, labels (`<core-scenery-maneuvers>`), wording, typographic marks and blank lines. Cut and paste; don't retype.
7. **Replace the moved text in the parent** with `#include "part-file.typ"` at the same place, so the reading order doesn't change. For Markdown, replace it with a link to the part, and add a `README.md` in the new folder that lists the parts in reading order.
8. **Fix paths.** If a part is in a different folder from the parent, update its `#import`, `#include` and image paths. Search the repository for links to the old file name or old anchors (`README.md`, `CONTRIBUTING.md`, `docs/design/`, `web/`) and update them.
9. **Check the result.**
   - Byte size: `wc -c <file>` for the parent and every part. Each should be under 28,000 bytes, or as close as a coherent split allows.
   - Build the book as `after.pdf`. Typst must compile with no new warnings, and no `@label` reference may break.
   - Compare the text: `pdftotext before.pdf - > before.txt`, the same for `after.pdf`, then `diff before.txt after.txt`. There should be no difference other than page breaks. Check page count, table of contents, section numbering and the pages around each split point for layout changes.
   - If you changed `docs/2d12System/`, run the web tests: `python3 -m unittest discover -s web -p 'test_*.py'`.
10. **Commit, one file per commit.** First commit each new part file on its own (`refactor(core): add chapter-2.10-conflict-system-aftermath.typ`). The parts aren't included yet, so the build still works after each commit. Then commit the parent with the text removed and the `#include` lines added (`refactor(core): split §10.8–10.14 out of chapter-2.10-conflict-system.typ`). Commit each fixed link in another file on its own. Last, commit the CHANGELOG entry.
11. **Add a CHANGELOG entry**, `### Changed — Split <file> (YYYY-MM-DD)`. List the new files and the sections each one holds, and state that the text moved unchanged and the build output is the same.
12. **Open the PR.** Link the Issue, list the before and after byte sizes, and say how you compared the builds. Reviewers check that the diff only moves text.

### When a change ripples

If a change renumbers sections or changes a term, search **both** books, both character sheets, the Optional Modules, the one-shots, the setting Markdown files and the Frontier Markdown editions for every reference, and fix them in the same PR. Update the Quick Reference of any book whose summary has changed.

## Errata vs. Revisions

- **Errata** (typos, broken references, contradictions, undefined terms): open a PR directly.
- **Revisions** (rebalancing an ability, changing a procedure or formula, adding a chapter): open an Issue first to agree on the scope. Revisions usually need a design note in `docs/design/` or the book's Design Notes section, with what to watch for in playtest.

## Rights in Contributions

The material in this repository is **all rights reserved** (see the [README](README.md#license)). By opening a pull request, you confirm the contribution is your own work, and you grant SkroxiousDM the right to use, change and publish it as part of the 2d12 System and its settings.

## Conduct

Be decent to one another. Criticise the work, not the person. Disagreement is welcome; hostility isn't.

## Contact

Open an Issue for anything, including larger design discussions, so the conversation stays with the repository.
