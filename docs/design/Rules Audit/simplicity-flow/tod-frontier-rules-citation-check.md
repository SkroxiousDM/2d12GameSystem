# Testament of Dust: Frontier Rules citation check

Checked against `main` (core files under `docs/2d12System/`) on 2026-12-12.

## Verified, no change

| Citation | Where used | Result |
|---|---|---|
| Core Rules §4.1 (Refresh, Tychē ceiling Refresh + 3) | Ill Omens §10.3 | Verified. |
| Core Rules §6.3 (tier 6 and Scars), §6.4 (Taken Out) | §5.2, §6, §7 | Verified. |
| Core Rules §9.2 (Woe spends) | §14 | Verified. Uncanny Speed's "1 Woe instead of 3" matches the core cost to change an unrevealed action. |
| Core Rules §10.4 (Conflict Types) | §11 | Verified. The core text says settings may add types and each needs a Disposition skill and a skill for every action. |
| Core Rules §10.1 (when to use a conflict) | Negotiation in §10.1 | Verified. Negotiation is a core conflict type. |
| Module A (Cyphers & Artifacts), Module B (The Grind & Travel) | §9, §12 | Verified by chapter file names and the Optional Modules chapter. |
| Module C.3 (Truth Generator Tables) | §12.1 | Verified. |
| World Turn: Module E.10, or Module C.5 without Module E | §10.1 | Verified. The earlier wording named only Module E. |

## Corrected in this commit

- **Escalation (Core Rules §9.3).** Core gives +1 Woe once per item per scene for items carried openly, and +1 Woe before the roll for an Escalation action. The draft said "once per scene" for every entry. The §8.3 paragraph now follows core.
- **§13 rank 2 claim.** The draft said any Scene Truth can be rank 2 and cited Core Rules §8. Core §8 says Truths have no rank and no modifier. The false citation and the rank 2 sentence are removed. See the query below.
- **Staking.** The draft said to make *staked* a Weaken or Create effect. In core, Weaken needs an explicit ability, and Create is a Maneuver purchase (Core Rules §10.6). *staked* is now a scene Truth bought with Create in a Maneuver.

## Editorial queries

### Editorial query: Scene Truths carry numeric modifiers
- Location: Frontier Rules §13 Scene Truths, §7.1 and §4.
- Type: contradiction
- Current wording: *Moonless*, *Thick Mist*, *Dust Storm*, *Frightened Villagers* and others give "+1 step Difficulty". *Merciless Sun* and *Sunlit* add Sun-Sick tiers.
- Related passage: Core Rules §8: "Truths have no rank and no modifier". A circumstance that helps or hinders a roll by a number is a Situational Condition with an unsigned rating, for example *thick smoke 3*.
- Possible readings: (a) convert these to Situational Conditions with unsigned ratings, as Module C.1 describes; (b) keep them as setting rules that override core, and say so; (c) keep the Truth and add a separate Condition where a number is needed.
- Mechanical impact: changes Difficulty and Sun-Sick handling in every scene.
- Decision needed: choose a reading. I haven't changed the numbers.

### Editorial query: Staked as a Truth
- Location: §8.1, §8.3.
- Type: ambiguity
- Problem: a created Truth lasts only for the scene unless +1 Power is paid (Core Rules §8.3), and Create costs 2 Power. A stake lasts until someone removes it.
- Decision needed: accept scene length plus the +1 Power for lasting, or write a setting exception.

### Editorial query: Sub-section numbers not checked
- Location: §6 ("Core Rules §6, Recovery") and §8.3 ("Generic Playbooks §2").
- Type: reference
- Problem: the core recovery rules sit inside Core Rules §6 and the equipment rules are in the Generic Playbooks chapter. I confirmed the chapters but not the sub-section numbers.
- Decision needed: none. Will check in the Playbooks pass.

## Checks

Done: read core §4, §6, §8, §9, §10, Module C and the Optional Modules chapter. Not done: Module A, B and E bodies, Typst build.