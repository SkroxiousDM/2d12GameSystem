# The Unfinished Effigy: Scene 1 simulation

**Status:** PLAYTEST tool. It supports `docs/design/Rules Audit/simplicity-flow/effigy-scene-1-balance-notes.md` and PR #111.

`scene1_sim.py` runs Monte Carlo fights between the six pregenerated characters and the Scene 1 reavers, aboard the *Shining Coin*. It reads no repository files. The cards, pregens and rules are written into the script as they stood on `main` at `90dfb73`, plus the Kossos card in PR #111.

## Running it

It needs Python 3 and nothing else. From this folder:

```bash
python3 scene1_sim.py --layout main  --kossos brute        # main at 90dfb73
python3 scene1_sim.py --layout fixed --kossos brute        # new layout, Brute Kossos
python3 scene1_sim.py                                      # PR #111: fixed layout, Skirmisher Kossos
```

| Option | Values | Default |
|---|---|---|
| `--layout` | `main`: Precia + Kossos + 1 group (13), +1 group at 5–6 PCs; `fixed`: Precia + Kossos (10), +1 group at 4–6 PCs | `fixed` |
| `--kossos` | `brute`: Attack +4, Heavy Hitter; `skirmisher`: Maneuver +4, Attack +2, Hit and Run | `skirmisher` |
| `--fights` | fights per party size | 20000 |
| `--seed` | RNG seed | 99 |
| `--sizes` | party sizes, comma-separated | `4,5,6` |

One RNG stream runs the party sizes in order. A result reproduces only with the same `--fights`, `--seed` and `--sizes`.

## Expected results

Party win rate at the default 20,000 fights and seed 99:

| Command | 4 PCs | 5 PCs | 6 PCs |
|---|---|---|---|
| `--layout main --kossos brute` | 54.2% | 36.0% | 35.9% |
| `--layout fixed --kossos brute` | 54.2% | 54.6% | 56.9% |
| default (PR #111) | 74.8% | 73.8% | 72.4% |

The script also reports these:

- Losses, mutual defeats and timeouts (12 exchanges).
- Volleys and exchanges per fight, and fights decided in the first exchange.
- The compromise grade on wins, and Last Stand use.
- Ketha's backlashes, Corruption and Weariness tiers.
- Dirty Tricks, Helps and Sōma spent.

## What it models

- **Setup.** The party is the first *n* of Nessa, Hadrek, Ketha, Yara, Maro and Aasiya: 5 PCs drops Aasiya, and 4 PCs also drops Maro. Hadrek leads the Disposition roll, rolling 2d12 + Fight +4 + Sōma Edge 2, ÷ 3, and the others back (+1 each). The reavers start with summed Grit. Woe starts at 2 per PC, and Weal at 0 (max 6).
- **Turn order.** Three volleys run per exchange, with continuous rotation and nobody acting twice in a row. The reinforcement group's +3 Grit arrives at the end of the first exchange.
- **Rolls.** Every roll keeps the Complication die, with at most 2 bonus dice. Independent tests are against 15 + the target's Guard. Versus tests compare totals and give Power by margin. Interactions follow the §10.5 table, including Feint versus Maneuver.
- **Power.** Power is 1 + Tag Power + 1 per full 3 points, +1 on a Critical Success. PCs use their sheet tags, and adversaries add a flat 1.
- **Effects.** Attack and Feint remove Power + 1. Defend restores up to the starting value. Maneuver buys Gain Position and Impede, and Ketha's spell buys *veil 1*. Pending effects don't stack.
- **Adversaries.** The model covers Command, Pack Tactics, Heavy Hitter and Hit and Run. It also covers Dirty Trick (1 Woe, once per exchange), Covering Move and Last Stand (2 Woe, one final volley, no recovery).
- **PCs.** The model covers Effort, Help, Weal-bought dice, Brutal, Shieldwall, Ghost, Opportunist, Alley Knife and Smooth Recovery. Ketha's Veil of Ash is cast as a Maneuver on Arcana +4 with the rote and Specialisation dice, Risky 3, with Focused Channel. Backlash follows Weariness, with buyoff, mitigation and Resistance, and Corruption follows G.8.

## Rulings and simplifications

These are simulation choices, not rules. See §5 and §6 of the balance notes.

- **Ratings.** Gear +1 counts as a roll modifier. Hadrek's Specialisation die applies to his Attack, and Nessa's applies to Maneuvers on deck.
- **Conditions.** *veil 1* and *locked shields 1* don't combine. Shieldwall fires when Hadrek Helps an ally's Defend.
- **Choices.** Players choose actions by role each volley, and nothing is scripted in advance. The GM uses fixed action mixes per adversary.
- **Ignored.** Narrative complications other than Ketha's backlash are ignored, and nobody goes overboard. NPCs don't change scripts.
- **Pack Tactics.** It triggers if any adversary has Attacked earlier in the exchange, including the group itself. That is looser than "another member".
- **Helpers.** Helpers are taken in party order, and each pays 1 point from their largest pool when it holds more than 3.
- **Kossos's tags.** His per-action tag numbers in the card data are unused, because adversaries use flat Tag Power.
