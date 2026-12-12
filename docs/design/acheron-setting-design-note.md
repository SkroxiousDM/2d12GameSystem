# Acheron setting: design note

**Status:** Draft for review. Proposal only; nothing here is an operative rule.
**Issue:** [#78](https://github.com/SkroxiousDM/2d12GameSystem/issues/78)
**Branch:** `feat/acheron-setting-draft`
**Source files:** `docs/Acheron/`
**Date:** 2026-12-11

## 1. Purpose

Acheron is a gritty, low-fantasy sword-and-sorcery setting for the 2d12 System. It tests whether the system's native pools, generic Playbooks and optional modules can carry a dungeon-delving fantasy game (ruins, treasure, monsters, magic) without new core rules.

The reference tone is the swords-and-sorcery of Fafhrd and the Gray Mouser and of Conan: competent, mortal heroes, scarce coin and costly magic.

## 2. Scope

The draft covers a world overview, setting Descriptors and Focuses, a configuration of Modules G and H, equipment and treasure, and a bestiary. It adds no core rule and edits no core file. It lives in its own folder, as CONTRIBUTING.md requires for setting material.

## 3. Decisions made

| Decision | Choice | Reason |
|---|---|---|
| Format | Markdown draft in a new `docs/Acheron/` folder | Fast to review. A Typst book can follow if the scope is approved. |
| Playbooks | The six generic Playbooks, unchanged | The brief asked for the generic set. |
| Magic | Module G (Spellcraft), configured | An earlier draft had its own Verb and Noun system. It duplicated Module G and conflicted with it, so it was dropped. |
| Magic Truth | *Magic Is Hungry* (Risky 2) | Fits *Sorcery Always Takes Something*. |
| Elements | Eight of twelve: Blood, Shade, Fire, Earth, Water, Name, Beast, Wyrd | Sword-and-sorcery set. Name is needed for Module H. |
| Optional costs | Corruption, Debt and Blood Price, all three | Makes sorcery costly, as the tone requires. |
| True Names | Module H, as an optional dependency | The Drowned Court and its spirits suit it. |
| Gear | Tags only | PC armour and weapon rules weren't confirmed. |

## 4. Rejected alternatives

- **A setting-specific Verb and Noun system.** Rejected because Module G already provides Element, Art and Conduit, and it would have added a second magic procedure.
- **A new Playbook for the sorcerer.** Rejected because the Arcana Adept already covers the role through Module G.1.
- **A Kind for the dead.** One setting Kind, Dead, in `05-bestiary.md`. Mindless dead have no Feint and can't be reasoned with; Bound dead think and each has a True Name (Module H). The Drowned Hierophant is Bound dead; the Ghoul Pack stays Beast.

## 5. Mechanical implications

- **Risky 3 pressure.** *Magic Is Hungry* makes every spell Risky 2. Blood Price adds 1, which reaches the Risky 3 cap. Nothing can raise it further, including a Site Truth or the GM's 1 Woe. Corruption stacks on top, so a desperate caster can reach a Pneuma Scar quickly. This is intended, but it is untested.
- **River-Marked Focus.** Tier 1 gives a Water rote through Module G.1 Witch Talent. Tier 2a rerolls the Risk die once per scene. That is an explicit exception to the generic rule that action rerolls leave the Risk die unchanged (Core Rules §2.8).
- **Module H.** It merged to `main` in PR #80 and is itself marked PLAYTEST. The sorcery chapter's §3.6 and one bestiary True Name depend on it.
- **Bestiary.** All seven cards use the core Rank table. "Other" is set to the Fair rating, and the setting Specials (Curse and the Dead Specials) are priced against the Woe table by estimate. Grave-Chill is 3 Woe, as both an area effect and a tier-3 status.

## 6. Open questions

1. Is a new setting folder the right container, and should it later become a Typst book?
2. Resolved: `acheron` is in the commit scope table in CONTRIBUTING.md on `main`.
3. Resolved: Module H merged to `main` in PR #80, so the dependent text stays.
4. What is the PC armour and weapon model? The draft leaves armour unresolved.
5. Resolved: each Focus goes in the Generic Focuses chapter for its category, §3 Combat to §8 Weird.
6. Resolved: one Dead Kind, with Mindless and Bound dead. Bound dead have a True Name.
7. Is the Risky 3 pressure acceptable?
8. Are the adversary values and setting Specials priced correctly?
9. Do the Core Rules citations still match `main`? It changed after the first draft.

## 7. What to watch in playtest

- How often casters reach 3 and 6 Corruption boxes, and whether Hungry plus Blood Price makes sorcery too punishing to use.
- Whether Debt ever gets used, or players always pay in Pneuma.
- Whether the Elements limited to eight still give casters enough range.
- Whether the six Focuses are balanced against the generic Focuses.
- How the bestiary performs against the legacy encounter budget. The budget is under playtest (Adversaries §5), so treat results as data, not as validation.
- Whether gear-as-tag feels like enough without an armour value.

## 8. Credits

Module G adapts *Witchery: A System of Magic for Tabletop Roleplaying* by Levi Kornelsen, used with permission. The Acheron draft reuses its Elements, Arts, Conduits and dangers and carries the same credit.

## 9. Checks not performed

- No Typst build or PDF rebuild.
- No playtest.
- Core citations not re-verified against current `main`.
- Adept scope labels not checked against the Adept chapter.
