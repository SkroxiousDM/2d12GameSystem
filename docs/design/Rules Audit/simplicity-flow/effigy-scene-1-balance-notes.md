# The Unfinished Effigy: Scene 1 balance pass

**Status:** Proposal for author review. Every number here is **PLAYTEST**.

**Branch:** `effigy-scene1-balance`, from `main` at `90dfb73`.

**Files:** `docs/OneShots/the-unfinished-effigy/03-adversaries.md` (Kossos card, §3.2), `docs/OneShots/the-unfinished-effigy/02-scenes.md` (Scene 1, *Who fights*). Patch: `effigy-scene-1-balance.patch`.

## 1. Why

The pregenerated-characters chapter asks for the Scene 1 adversary numbers to be checked against a party of six. A Monte Carlo simulation of Scene 1 showed the current layout is much harder than a beginner teaching fight should be, and that the fifth and sixth characters barely change the result.

## 2. Target

The author set a target of a **75% party win rate** at 4, 5 and 6 characters, reached by lowering Kossos's Attack.

## 3. Decisions taken

1. **Layout.** At 4 to 6 characters, Precia and Kossos start on deck, and one River Reaver group arrives as a reinforcement at the end of the first exchange (10, +3). The 7-character row drops one group to match (13, +3); this row is untested.
2. **Kossos.** He is rebuilt from Brute to Skirmisher (option B1). Maneuver +4 is his Best action, Attack +2 and Defend +2 are Fair, and Feint +0 is Weak. He takes the Skirmisher role trait Hit and Run in place of Heavy Hitter, and keeps Dirty Trick at 1 Woe.
3. **Tags.** *heavy maul* becomes *shoulders through a crowd*, so that the power tags explain the Best action (Adversaries, Step 4). His Harm (*battered −3*, iron-shod maul) is unchanged.
4. **Tell.** The Tell is redrafted as a Skirmisher's: *he spits on his palms and steps round to your open side.*

## 4. Results

These are 20,000 fights per party size, seed 99, with 10,000-fight sweeps at seed 7. Party win rate:

| Layout and Kossos card | 4 PCs | 5 PCs | 6 PCs |
|---|---|---|---|
| Current `main` (13, +3 at 5 and 6 PCs; Brute) | 54.2% | 36.0% | 35.9% |
| New layout (10, +3), Brute Kossos | 54.2% | 54.6% | 56.9% |
| **New layout, Skirmisher Kossos (this pass)** | **74.8%** | **73.8%** | **72.4%** |

The 4-PC rows match because `main` already uses the 10, +3 layout at 4 characters.

The proposed version, with 4 / 5 / 6 PCs:

| Measure | 4 PCs | 5 PCs | 6 PCs |
|---|---|---|---|
| Party loses | 19.8% | 21.5% | 25.8% |
| Both sides lose together | 5.5% | 4.7% | 1.7% |
| Mean volleys | 7.6 | 7.8 | 8.8 |
| Mean exchanges | 2.8 | 2.9 | 3.1 |
| Fight over in the first exchange | 25% | 24% | 24% |
| Wins at Major compromise | 6% | 8% | 5% |
| Precia's Last Stand fired | 79% | 77% | 74% |
| Party won after Last Stand | 95% | 96% | 98% |
| Dirty Tricks per fight | 0.51 | 0.50 | 0.58 |

## 5. Rules and rulings in the simulation

The simulation uses the Core Rules and Adversaries on `main`: §2 resolution, §10 scripted conflict and Adversaries setup, flat Tag Power, Command, Pack Tactics, Dirty Trick, Covering Move, Last Stand and reinforcement Grit. It also uses Module G for Ketha's Veil of Ash. These rulings belong to the simulation, not to the rules:

- **Party.** The 5-PC party drops Aasiya; the 4-PC party also drops Maro. Hadrek leads the Disposition roll, and every other character backs. Woe starts at 2 per PC.
- **Guard.** Guard raises the Difficulty to 15 + Guard on the PC's independent test against that adversary, and doesn't apply in versus tests.
- **Command.** Command stays on all fight, because no Scene 1 pregen can Take Out Precia.
- **Ketha.** Veil of Ash is her Maneuver, rolled on Arcana +4 with the rote die and the Specialisation die, and Risky 3 in sight of the river. *veil 1* adds +1 to the target's Defend. She buys off minor backlash, mitigates the rest with surplus Power, then Resists. Corruption follows G.8.
- **Hadrek.** Shieldwall fires when Hadrek Helps an ally's Defend. *locked shields 1* and *veil 1* don't combine. His Specialisation die applies to his Attack.
- **Nessa.** Ghost and her Specialisation apply to Maneuvers on deck. An "opening" for Opportunist is a pending Gain Position.
- **Player behaviour.** No action is scripted in advance. Players choose by role each volley and Defend more when Disposition is low. Characters not acting Help, up to the 2-bonus-dice cap.
- **Simplifications.** Narrative complications other than Ketha's backlash have no mechanical effect, and nobody goes overboard. NPCs don't change their scripts.

## 6. Open flags

1. **Correction to the earlier figures.** The first runs gave Kossos 2 Tag Power on Attack and the reavers none on some actions. Adversaries add a flat 1 (Adversaries, *Flat Tag Power*). The figures in §4 use the corrected rule. Under the corrected rule, Option B (no Attack tags) isn't a legal card change; this is why B1 was chosen.
2. **Captain down never triggers.** Ordinary Attacks inflict no statuses and no pregen can impose one in Scene 1, so Precia and Kossos can't be Taken Out. Every win ends at 0 Disposition. Consider whether the *Captain down* bullet should say so, or whether a status route should exist.
3. **Last Stand has little bite.** It fires in about three wins in four, and the party still wins 95% or more of those fights.
4. **Bodyguard is inert in Scene 1.** No adversary imposes a status Hadrek could intercept.
5. **Special count.** Kossos has one Special. The Established rank lists 2. This is unchanged from `main`.
6. **Weakness tag count.** Kossos has two weakness tags. The Established rank lists 1. This is unchanged from `main`.
7. **7 characters.** The 7-character row (13, +3) is a proportional change and hasn't been simulated.
8. **Budget wording.** At 13 with the reinforcement, Scene 1 sits at P + 1, P and P − 1 for 4, 5 and 6 characters. The Standard label in the table is unchanged.
