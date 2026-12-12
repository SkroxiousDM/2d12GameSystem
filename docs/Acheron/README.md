# Acheron: a sword-and-sorcery setting for the 2d12 System

**Status:** Draft v0.2 for author review. Nothing here is approved, built or merged.

Acheron is a gritty, low-fantasy sword-and-sorcery setting: thieves in rotting cities, mercenaries in dead empires and sorcery that always costs something. It plays like a dungeon-delving fantasy game (ruins, treasure, monsters, magic) and uses the core rulebook's native pools and generic Playbooks.

## Contents

| File | Contents |
|---|---|
| `01-the-world.md` | Premise, Truths, geography, factions, adventure sites |
| `02-descriptors-playbooks-focuses.md` | Eight setting Descriptors, Playbook guidance, six draft Focuses |
| `03-sorcery-configuration.md` | Short configuration of Module G (Spellcraft) and Module H (True Names) |
| `04-equipment-and-treasure.md` | Gear, armour, weapons, Conduit materials, wealth, treasure |
| `05-bestiary.md` | Seven adversary cards and building notes |

## Conventions

- Pools: Sōma, Mētis, Psychē, Pneuma. Resources: Tychē Points, Weal, Woe.
- Canadian spelling and metric units.
- Personal statuses use signed values: *wounded −2*, *warded +2*. Situational Conditions are unsigned: *smoke cover 2*.
- Core rules are cited by name and section, for example Core Rules §2.5. Module rules are cited as Module G.x or H.x.
- Anything marked **PLAYTEST** is a proposal, not an operative rule.

## Editorial queries

### Editorial query: Armour and equipment rules for PCs
- Type: ambiguity
- Problem: The adversary chapter defines Armour for NPCs (−1 tier of physical harm per point). I haven't confirmed how PC armour and weapons work, so `04-equipment-and-treasure.md` expresses gear as tags and leaves armour unresolved.
- Decision needed: Confirm the PC armour and weapon model.

### Editorial query: Focus format and balance
- Type: ambiguity
- Problem: The six Focuses now use the full generic Focus format (approved), but their costs and limits haven't been checked against the generic Focuses in play.
- Proposed chapter assignments, following each Focus's category:

  | Focus | Generic Focuses chapter |
  |---|---|
  | Shieldwall | §3 Combat Focuses |
  | Alley Knife | §4 Stealth & Precision Focuses |
  | Old Hand Reader | §5 Knowledge Focuses |
  | Silver Tongue | §6 Social Focuses |
  | Horse-Clan Rider | §7 Wilderness & Travel Focuses |
  | River-Marked ◈ | §8 Weird Focuses |

- Decision needed: Confirm these assignments, or approve a new setting chapter instead. Playtest the balance.

### Editorial query: Kind packages
- Type: ambiguity
- Problem: The bestiary uses only the core Human, Beast and Guardian Kinds. A setting may add Kinds (the dead, spawn of the river).
- Decision needed: Add a setting Kind, or keep the stand-ins.

### Editorial query: Risky 3 pressure
- Type: mechanical impact
- Problem: *Magic Is Hungry* (Risky 2) with Blood Price (+1) reaches the Risky 3 cap, and Corruption stacks on top.
- Decision needed: Confirm this is intended. Treat it as a playtest watch item.

### Editorial query: Core citations
- Type: reference
- Problem: `main` changed after my first read. Re-check every Core Rules section reference against the current source before merging.

### Process
- CONTRIBUTING.md treats a new setting as a revision. It needs an Issue to agree scope, a design note, a CHANGELOG entry and the new commit scope `acheron`.
- Proposed branch: `feat/acheron-setting-draft`. Proposed commit: `feat(acheron): add draft sword-and-sorcery setting`.
