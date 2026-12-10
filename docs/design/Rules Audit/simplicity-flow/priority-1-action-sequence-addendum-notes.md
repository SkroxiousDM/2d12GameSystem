# Priority 1 addendum notes

Status: proposal only. Apply priority-1-action-sequence.patch first, then priority-1-action-sequence-addendum.patch. Neither is applied to any rulebook file.

## Why
The Priority 2 timing audit found that the Quick Reference Automatic success paragraph still said post-success Effort Power is bought before allocation and mitigation. The main patch changed the equivalent sentence in Core Rules 2.4 but missed this one. The addendum makes the Quick Reference point to the same timing in Core Rules 2.6.

## Author rulings recorded with this addendum
- In the Quick Reference GM Strip and Core Rules 2.6, declare mitigation means choosing to mitigate, not committing amounts. The Strip order and the Priority 1 order do not conflict on that point.
- Priority 2 direction: build a dedicated player-facing volley sequence in the core conflict chapter, with the interaction matrix and the permitted-purchase table beside it. Adversaries 7.7 stays the adversary detail.
- In a scripted conflict, Woe buyoff, Effort and Weal purchases, mitigation and Resistance all finish before purchases and supplementary declarations close under Adversaries 7.7. Later windows, such as Scan's cancellation of a purchased Impede or Gain Position, follow the close.

## Terminology note
Reaction is not a defined term in the core rules. Adversaries 7.7 and the Quick Reference GM Strip use it loosely for named abilities with their own windows, chiefly Scan; a PLAYTEST comment in the cyphers module uses it for the Ward token. The Priority 2 volley sequence should name those abilities and their windows and should not introduce reaction as a rules term.

## Still open
- Under the ruling above, Power purchases close when Resistance begins, while Adversaries 7.7 closes purchases and supplementary Special declarations together after Resistance would already have finished. Do Special declarations stay open through Resistance, or do they also close when Resistance begins?
- Ordering of a GM-bought complication's Woe relative to the GM's Special declarations.

## Validation
Performed: read of the source paragraph on main (4537df06f483511da9b405f27f07c416ffd9c966). Not performed: git apply --check against a real checkout, build, page inspection.
