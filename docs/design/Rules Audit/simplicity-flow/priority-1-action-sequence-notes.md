# Priority 1 review notes: action sequence and success versus sufficient effect

Status: applied on branch fix/core-action-sequence-priority-1 (2026-12-10), one commit per rulebook file: 3ed2349 (chapter-2.2), 43ea118 (chapter-2.13), 2199e6c (chapter-7), 3acb8fe (Adversaries Part 3). Not yet merged to main. Patch order was priority-1-action-sequence.patch, then priority-1-action-sequence-addendum.patch.

## Baseline
- Repository SkroxiousDM/2d12GameSystem, base main at 4537df06f483511da9b405f27f07c416ffd9c966.
- Working tree and local branch were not inspected (remote-only tooling). Author instruction: treat main as the base.
- SOURCE-OF-TRUTH.md, CONTRIBUTING.md and STYLE-GUIDE.md were read from Project copies; the repository copies of CONTRIBUTING.md and STYLE-GUIDE.md were not read.

## Approved author corrections applied in the patch
1. The GM describes every complication (concrete consequence and original severity) at the same time, before any Effort is assigned.
2. For each complication the player then chooses Woe buyoff first.
3. Power bought after success with Effort or Weal is assigned after that, and can fund Effects, mitigation or both.
4. The same timing applies to Risky and GM-bought complications and to automatic success.
5. Power purchases close once Resistance begins.
6. Scripted-conflict declaration timing: flagged, not changed.

## Proposed changes (priority-1-action-sequence.patch)
- chapter-2.2-core-resolution.typ: new ten-step action sequence, a Success-isn't-the-goal paragraph and a list of cases that change the sequence, placed before 2.1; Failure Power paragraph moved to just before Failure with a Benefit (text unchanged); the 2.4 automatic-success sentence now points to the 2.6 timing instead of saying purchases come before allocation and mitigation; new 2.6 paragraph Power bought after success.
- chapter-2.13-example-of-play.typ: new 13.2, four examples (Tarin, Stealth +2, quick hands, Standard 15, 3-segment clock).
- chapter-7-appendix-a-quick-reference.typ: one added paragraph after the complication list.

## Example arithmetic
| Case | Dice (Complication / other) | Total | Outcome | Power | Result |
|---|---|---|---|---|---|
| 1 | 4 / 12 | 18 | Clean Success | 1 + 1 + 1 Tag = 3 | clock 3 of 3 |
| 2 | 3 / 11 | 16 | Clean Success | 1 + 0 + 1 Tag = 2 | clock 2 of 3 |
| 3 | 9 / 7 | 18 | Success with Complication | 3 | clock 3 of 3, minor complication accepted |
| 4 | 3 / 8 | 13 | Failure with a Benefit | 0 | clock 0 of 3 |

## Editorial queries (unresolved)
- Quick Reference GM Strip (Declarations and reactions) says to declare mitigation before Power purchases and supplementary declarations close. This conflicts with the ruled order for ordinary actions. Flagged for Priority 2; the patch does not change the GM Strip.
- chapter-2.9-weal-and-woe.typ lists +1 Power for 2 Weal with no timing statement. The new 2.6 paragraph supplies it; no 2.9 edit proposed.
- 13.2 follows 13.1 to avoid renumbering.
- chapter-2.2-core-resolution.typ was 28,137 bytes on main, above the 28,000-byte recommendation; the patch adds about 3 KB.
- The Success-isn't-the-goal paragraph repeats the home rule in 2.5 and can be cut to a pointer.
- Not yet read: the repository CONTRIBUTING.md and STYLE-GUIDE.md, the glossary, the character sheet, 2.7 Progress Clocks and the earlier simplicity-flow notes.

## Dependencies on queued priorities
- P2 (scripted-conflict flow): the GM Strip conflict above.
- P4 (complication-response aid): should follow the ruled order.
- P3, P5, P6, P7, P8: none found.

## Validation
Performed: source read-through; example arithmetic checked in a script; label check against the source; git apply --check against stand-in files built from transcribed lines (format check only).
Not performed: apply against a real checkout, Typst build, page inspection, CHANGELOG entry (deferred until the source edits land), search of other books and the character sheet.
