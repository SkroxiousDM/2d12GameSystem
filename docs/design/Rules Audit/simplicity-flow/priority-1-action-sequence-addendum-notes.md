# Priority 1 addendum notes

Status: proposal only. Apply priority-1-action-sequence.patch first, then this addendum. Neither is applied to any rulebook file.

## Why
The Priority 2 timing audit found that the Quick Reference Automatic success paragraph still said post-success Effort Power is bought before allocation and mitigation. The main patch changed the equivalent sentence in Core Rules 2.4 but missed this one. The addendum makes the Quick Reference point to the same timing in Core Rules 2.6.

## Author rulings recorded with this addendum
- In the Quick Reference GM Strip and Core Rules 2.6, declare mitigation means choosing to mitigate, not committing amounts. The Strip order and the Priority 1 order do not conflict on that point.
- Priority 2 direction: build a dedicated player-facing volley sequence in the core conflict chapter, with the interaction matrix and the permitted-purchase table beside it. Adversaries 7.7 stays the adversary detail.

## Still open
- In a scripted conflict, does complication Resistance happen before or after reactions are resolved? Adversaries 7.7 closes purchases before reactions; the ruled Priority 1 close point is when Resistance begins.
- Where buyoff, mitigation and Resistance fall relative to reactions inside a volley.
- Ordering of a GM-bought complication's Woe relative to Special declarations.

## Validation
Performed: read of the source paragraph on main (4537df06f483511da9b405f27f07c416ffd9c966). Not performed: git apply --check against a real checkout, build, page inspection.
