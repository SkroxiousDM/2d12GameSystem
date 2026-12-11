# Contributing to the 2d12 System

This repository is the working source for **The 2d12 System** core rulebook and its settings. Errata, playtest reports, suggestions and pull requests are welcome.

Read the [README](README.md) first for the layout, the books and how to build them.

Contributors and AI editors must also follow the [Contributor and AI editorial style guide](STYLE-GUIDE.md) for the whole system's plain, table-facing voice, Canadian English, terminology, mechanical fidelity and notation. Personal statuses use explicit signed values with a space after the name: *warded +2* and *wounded −2*. The negative sign is a true minus sign (`−`, U+2212), not a hyphen. Signed notation does not override a status's specific rules or grant a roll modifier by itself.

## Where Things Live

| You want to change | Edit this file |
|---|---|
| Core rules, Optional Modules, generic Descriptors, Playbooks or Focuses, the core Quick Reference | `docs/2d12System/the-2d12-system-v2-core-rulebook.typ` |
| Frontier rules, Descriptors, Playbooks or Focuses, the Frontier Quick Reference | `docs/TestamentOfDust/testament-of-dust-v2-setting-book.typ` |
| The character sheet | `docs/2d12-character-sheet-v2.typ` |
| Design reasoning, drafts, playtest reports | A new or existing file in `docs/design/` |

**Which book does a rule belong in?** If it works in any genre, it goes in the core rulebook. If it names Frontier things (vampires, dhampirs, the Bled, old-world works, Frontier skills), it goes in the setting book. The core rulebook mustn't refer to any specific setting. Talk about "setting rules" or "creature rank" in general terms instead.

**Don't edit** anything in `docs/Archive/`. They're kept for history only.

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
2. **Edit** the Typst source, not the PDF.
3. **Rebuild** the PDF for every book you changed (see [Building the PDFs](README.md#building-the-pdfs)) with the correct fonts installed. Check the affected pages for overflow, clipped text and broken tables. Commit the source and the PDF together.
4. **Update the CHANGELOG** (see below).
5. **Commit** using conventional commit messages (see below).
6. **Open a pull request** into `main`. Say what changed and why, list the sections you touched, and link the related Issue.
7. **Review.** A PR needs **two approving reviews**. Approval must come after the last push, and a new push dismisses earlier approvals.

Keep each PR to one topic. If a change touches both books, such as a core rule that the Frontier text also restates, update both books in the same PR.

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
| `acheron` | Acheron setting                           |
| `repo`    | README, CONTRIBUTING, rulesets, structure |

How to choose a type for rules work:

- `feat`: a new rule, ability, Focus, Playbook or chapter.
- `fix`: errata, such as a typo, contradiction or broken cross-reference.
- `refactor`: a rewrite or renumbering that doesn't change how the game plays.
- `style`: layout, fonts, colours or art placement only.
- `docs`: repository documentation, design notes or playtest reports.
- `build`: regenerated PDFs on their own.

Add `!` for a change that breaks existing characters or cross-references, such as renumbered sections or a changed pool formula.

Examples:

```
feat(core): Attack and Feint remove committed Power + 1 Disposition
fix(tod): correct Hard to Kill reference to Frontier Rules §5.2
refactor(core)!: renumber Core Rules §10.3–10.14
docs(repo): rewrite README for the split books
```

### Changelog

Add an entry under `## [Unreleased]` in [`CHANGELOG.md`](CHANGELOG.md). Use a heading in the form `### Added|Changed|Fixed|Removed — Short title (YYYY-MM-DD)`. Name the book and sections, and say what changed. Put the newest entry at the top.

## Style Conventions

Use [STYLE-GUIDE.md](STYLE-GUIDE.md) for editorial voice and signed personal status notation. The source-specific conventions below still apply. Flag terminology or spelling conflicts for review rather than silently renaming mechanics.

### Rules text

- **House names, always.** Use **Sōma, Akmē, Psychē, Pneuma** for the pools, plus **Tychē Points**, **Woe** and **Weal**. Use the playbook names **Bellator, Furcifer, Savant, Interlocutor, Explorator, Adept**. Never use the working names (Vitality, Threat, Fate, Bruiser...) except in the terminology tables.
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

### When a change ripples

If a change renumbers sections or changes a term, search **both** books, the character sheet and the Frontier Markdown editions for every reference, and fix them in the same PR. Update the Quick Reference of any book whose summary has changed.

## Errata vs. Revisions

- **Errata** (typos, broken references, contradictions, undefined terms): open a PR directly.
- **Revisions** (rebalancing an ability, changing a procedure or formula, adding a chapter): open an Issue first to agree on the scope. Revisions usually need a design note in `docs/design/` or the book's Design Notes section, with what to watch for in playtest.

## Rights in Contributions

The material in this repository is **all rights reserved** (see the [README](README.md#license)). By opening a pull request, you confirm the contribution is your own work, and you grant SkroxiousDM the right to use, change and publish it as part of the 2d12 System and its settings.

## Conduct

Be decent to one another. Criticise the work, not the person. Disagreement is welcome; hostility isn't.

## Contact

Open an Issue for anything, including larger design discussions, so the conversation stays with the repository.
