# Testament of Dust: finishing procedure and treatment check

Checked against `main` (core files under `docs/2d12System/`) on 2026-12-13.

## Verified

| Citation | Where used | Result |
|---|---|---|
| Core Rules §10.12, Defeat and Finishing Procedures | §5.2 | Verified. Victory earns the chance to attempt a finishing procedure: finish the deciding volley, resolve the procedure as its entry describes, then settle compromise. Core §10.15 step 22 agrees. |
| Core Rules §6.7, Immediate death and definitive care | §5.2, §6 | Verified. Immediate death needs a danger announced before the roll, with Resistance, escape or interruption allowed where their rules permit. Definitive care is a suitable procedure, facility or specialist and applies to life-threatening tier-6 harm. |
| Core Rules §6.6, Treatment and Healing | §6 | Verified. This is the correct number. The earlier text said "§6, Recovery". |
| Core Rules §5, Create a Truth price | §8.1 | Verified through the scenery-Maneuver playtest note, which cites §5 for the 2-Power Truth cost. |
| Core Rules §10.11 | §5.2 | An accepted injury can't cancel a finishing procedure. No change needed. |

## Fixed in this commit

- §5.2: the winning side attempts the finishing procedure, and Resistance, escape or interruption stay available as core permits (Core Rules §6.7).
- §6: both "Core Rules §6, Recovery" citations now point to §6.6 or §6.7. Transfusion counts as definitive care only for life-threatening tier-6 Bled.

## Author decision applied: Bled recovery intervals

Core healing intervals (Core Rules §6.6) are one night at tier 1, one day at tier 2, three days at tier 3, one week at tier 4 and treatment plus one week at tier 5. By author ruling (option b), Bled keeps its faster setting intervals, which replace the core intervals for Bled only:

- Tier 1: one full night of safe rest with food and water, once further blood loss has stopped.
- Tiers 2 to 5: appropriate care and a full day of safe rest with food and water remove one tier.
- Tier 6: definitive care first (Core Rules §6.7).

This is a new setting rule, kept because core lets a setting book give specific rules for its own harm. The transfusion tier-lowering effect stays cut.

## Editorial queries

### Editorial query: Bled intervals as a setting rule
- Location: §6.
- Type: mechanical impact
- Problem: Bled recovers faster than core injuries at tiers 3 to 5. This is an approved exception, recorded for playtest.
- Decision needed: none. Watch in playtest.

### Editorial query: Failed finishing roll
- Location: §5.2.
- Type: ambiguity
- Problem: core leaves failure to the entry, so the complication and Woe buy-off are a setting rule.
- Decision needed: none unless you want a different failure outcome.

## Checks

Done: read Core Rules §6.5 to §6.8 and §10.8 to §10.16. Not done: Typst build.
