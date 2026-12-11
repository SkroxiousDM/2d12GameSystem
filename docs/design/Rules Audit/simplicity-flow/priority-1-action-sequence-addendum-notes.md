# Priority 1 addendum notes

Status: applied on branch fix/core-action-sequence-priority-1 (2026-12-10), one commit per rulebook file: 3ed2349 (chapter-2.2), 43ea118 (chapter-2.13), 2199e6c (chapter-7), 3acb8fe (Adversaries Part 3). Not yet merged to main. Patch order was priority-1-action-sequence.patch, then priority-1-action-sequence-addendum.patch.

## Why
The Priority 2 timing audit found that the Quick Reference Automatic success paragraph still said post-success Effort Power is bought before allocation and mitigation. The main patch changed the equivalent sentence in Core Rules 2.4 but missed this one. The addendum makes the Quick Reference point to the same timing in Core Rules 2.6.

## Author rulings recorded with this addendum
- In the Quick Reference GM Strip and Core Rules 2.6, declare mitigation means choosing to mitigate, not committing amounts. The Strip order and the Priority 1 order do not conflict on that point.
- Priority 2 direction: build a dedicated player-facing volley sequence in the core conflict chapter, with the interaction matrix and the permitted-purchase table beside it. Adversaries 7.7 stays the adversary detail.
- In a scripted conflict, Woe buyoff, Effort and Weal purchases, mitigation and Resistance all finish before purchases and supplementary declarations close under Adversaries 7.7. Later windows, such as Scan's cancellation of a purchased Impede or Gain Position, follow the close.

## Ruling recorded 2026-12-10
- Supplementary Special declarations aren't Power purchases, so the close at the start of Resistance doesn't apply to them. The GM declares and pays for them (usually with Woe) in the supplementary declaration step of Adversaries 7.7, which stays open through Resistance and closes with purchases and supplementary declarations as 7.7 sets out. No patch change is needed.
- Buyoff of a GM-bought complication stays as written in Core Rules 2.6, 2.9 and the Quick Reference: the player gives the GM 1/2/3 Woe by original severity, and the GM's purchasing Woe isn't refunded. No change.
- A GM-bought complication comes first. In a volley, the GM adds any GM-bought complication to a player character's roll and the player's response (buyoff, then mitigation, then Resistance) finishes before the adversary's supplementary declaration step under Adversaries 7.7. Woe the GM gains from that buyoff can pay for a Special declared in the same volley.
  - Approved wording (2026-12-10), added to priority-1-action-sequence-addendum.patch after the first sentence of Adversaries 7.7 (chapter-adversaries-part-3.typ): "If the GM buys a complication on an opposing player character's roll in the same volley, add it and finish the player's response first, including any buyoff; Woe gained from that buyoff can pay for Specials declared here (Core Rules @core-doubles)."

## Terminology note
Reaction is not a defined term in the core rules. Adversaries 7.7 and the Quick Reference GM Strip use it loosely for named abilities with their own windows, chiefly Scan; a PLAYTEST comment in the cyphers module uses it for the Ward token. The Priority 2 volley sequence should name those abilities and their windows and should not introduce reaction as a rules term.

## Still open
- None. Both sequence questions are ruled.

## Validation
Rechecked 2026-12-10 after adding the Adversaries 7.7 sentence: both Priority 1 patches apply in order to main and to the review branch (with the examples-of-play fixes applied), and the core book compiles with them. Not performed: page inspection.

Earlier: read of the source paragraph on main (4537df06f483511da9b405f27f07c416ffd9c966). Not performed: git apply --check against a real checkout, build, page inspection.
