# True Names (Module H) — review notes, pass 1

Status: applied to branch `feat/core-module-h-true-names`; not merged. Source of truth: `main`, `docs/2d12System/`.
Adapts "True Names in Elf Games" by W. F. Smith (Prismatic Wasteland).

## Author decisions applied
- Name Element handles guessing (Name-Divining) and commanding (Name-Dominating).
- Corruption link approved: under G.8, Exposure counts as backlash (H.4).
- Exposure is defined only in H.4. Module G (G.6) and Module F are not edited.
- Non-casters stay excluded (departs from the article). Credit line is enough; no permission note.

## Files in this commit
1. New: `chapter-3-module-h-true-names.typ` (H.1–H.6).
2. `chapter-3-optional-modules.typ`: blurb (Seven to Eight, adds true names), Combining Modules bullet, Sources credit, include.
3. This notes file.

## Not done
- `CHANGELOG.md` entry: the whole file could not be retrieved, so it was left out to avoid overwriting entries. Add under `## [Unreleased]`, newest first:
  `### Added — Module H: True Names (2026-12-10)` summarizing H.1–H.6, the Name-spell resolution, Exposure in H.4, and the Optional Modules chapter updates. Marked PLAYTEST; not built or rendered.
- Typst build, layout and label checks; PDFs (CI rebuilds on `main`).
- Quick Reference and glossary review.

## Playtest flags
- Guess Difficulty by missing words; related-command step (−3); Exposure severities.
- Risky rating plus Exposure gives two complication sources.
- Summon and command Effects are left to the GM (Dominating: Create, Weaken, Advance).
