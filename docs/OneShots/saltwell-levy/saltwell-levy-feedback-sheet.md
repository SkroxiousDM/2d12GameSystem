# The Saltwell Levy: Playtest Feedback Sheet

Fill this in during and right after the session. The GM keeps the log in Part B; each player completes a copy of Part C. Use the adventure's section numbers when noting where something happened.

## Part A: Session record

| Field | Entry |
|---|---|
| Date | |
| GM | |
| Players (6) | |
| Repo revision (commit on `main`) | |
| Total time | |
| Time spent on character creation | |
| Scenes played (1–7) | |
| Scenes cut or shortened | |
| Ending reached | Vesna destroyed / Pryne exposed / New Compact bound / PCs defeated / other: |

### Party

| PC | Descriptor · Playbook · Focus | Top skill | Boosted skill (Module F) | Dhampir? |
|---|---|---|---|---|
| 1 | | | | |
| 2 | | | | |
| 3 | | | | |
| 4 | | | | |
| 5 | | | | |
| 6 | | | | |

## Part B: GM log

### B1. Conflict record

Fill in one row per conflict.

| Scene | Type | PC start (roll → adjusted) | Opposition start | Superiority applied? | Exchanges | Volleys | Winner | Compromise | Injury trades | Taken Out / Dying |
|---|---|---|---|---|---|---|---|---|---|---|
| 4 | Fight | | 11 → | | | | | | | |
| 5 | Estate Assault | | 8 → | | | | | | | |
| 6 | Duel of Wills | | 10 → | | | | | | | |
| 7 | | | | | | | | | | |

| Scene | Reserve Grit available | Reserve Grit introduced | Calls made (cost) | Last Stand used? | Phases | Concession offered? |
|---|---|---|---|---|---|---|
| 4 | 6 | | | | — | |
| 5 | 0 | — | — | — | — | |
| 7 | | | | | | |

### B2. Woe economy

| Source | Woe gained | Notes |
|---|---|---|
| Session start | 12 | |
| Ill Omen | | Declared? Scene? |
| Player-bought dice | | |
| Complication buyoffs (minor/moderate/major) | | |
| Escalation | | |
| Cypher over-limit | | |
| Vesna's Introduction Woe | | |
| **Total gained** | | |

| Spend | Woe spent | Notes |
|---|---|---|
| Adversary bonus dice | | |
| Specials | | Which ones? |
| Vampire Woe spends | | Presence, Summon the Household, Blood Reserve… |
| GM-bought complications | | |
| Script changes | | |
| Danger-clock ticks | | |
| **Total spent** | | |
| **Unspent at session end** | | |

### B3. Clocks

| Clock | Size | Final segments | What ticked it | Did it create pressure? (1–5) |
|---|---|---|---|---|
| *They Know We Know* | 6 | | | |
| *Guardian Machines* | 4 | | | |
| *Clear the Intake* | 4 | | | |
| *Dawn* | 8 | | | |
| *The House Burns* | 6 | | | |
| *The New Compact* | 4 | | | |

### B4. Inquiry (Module F)

| Scene | Core clues found (by skill) | Clues that had to float | Probes (success/fail) | Buys (pool and cost) | Insight types chosen |
|---|---|---|---|---|---|
| 2 | | | | | |
| 3 | | | | | |
| 5 | | | | | |
| 6 | | | | | |

- Did the leveraged clue (Lettie Haws) work, or did the table stall? 
- Did anyone chase the red herring (the veiled woman buying blood)? 
- Did players choose between Probe and Buy, or default to one? Why? 

### B5. Cyphers and artifacts (Module A)

| Item | Used? | Scene | Action used on | Power spent / wasted | Problems |
|---|---|---|---|---|---|
| Starting cyphers (list) | | | | | |
| Healing gel | | | | | |
| Blood ampoule | | | | | |
| Electro-whip charge | | | | | |
| True-light capsule | | | | | |
| Mist grenade | | | | | |
| Bloodline vial | | | | | |
| Blood Locket (depletion rolls) | | | | | |
| Order Sidearm (attuned?) | | | | | |

- Did anyone go over the Cypher Limit? Volatile result? 
- Were cyphers hoarded or spent? 

### B6. Frontier rules

| Rule | Came up? | Clear at the table? (Y/N) | Notes |
|---|---|---|---|
| Time-of-day Truth every scene | | | |
| Sun-Sick (dhampir) | | | |
| Thirst | | | |
| Bled and Truth 8 | | | |
| Blood Debt penalty on Vesna | | | |
| Weakness compel (*proud beyond reason*) | | | |
| Presence | | | |
| Duel of Wills with ordinary compromise only | | | |
| Rated scene Conditions (*frightened villagers 2*, *thick mist 2*, *hostile crowd 2*) | | | |
| Finishing a vampire (Standard 15 + Guard, one attempt) | | | |
| Staking as a 3-Power Truth | | | |
| Hard to Kill at tier 6 (Taken Out, not dead) | | | |
| Blood Reserve | | | |
| Charter-speech reading / composing | | | |
| Ill Omen | | | |
| Escalation (per item; +1 on declaring a risky action) | | | |
| Siege Until Dawn with racing *Dawn* / *The House Burns* clocks | | | |

### B7. Rulings log

Write down every ruling you made where the text was silent, unclear or contradictory. These are the most useful lines on the sheet.

| # | Scene | Situation | Rule consulted | Ruling made | Time lost |
|---|---|---|---|---|---|
| 1 | | | | | |
| 2 | | | | | |
| 3 | | | | | |
| 4 | | | | | |
| 5 | | | | | |
| 6 | | | | | |
| 7 | | | | | |
| 8 | | | | | |

### B8. Known text issues to check

Checked against `main` after the Frontier rules pass (PR #92). The Pride cost, the "Success at a Cost" staking wording and the transfusion-kit roll bonus are fixed on `main`. Note whether each remaining item caused trouble in play.

| # | Location | Issue | Caused trouble? |
|---|---|---|---|
| 1 | Setting book, Terminology table | Still lists Momentum → *Fortune* as the house name; the core uses *Weal*. | |
| 2 | Frontier Focuses, Hunter (`tod-focuses-hunter.typ`) | An ability grants "+1 Fortune". Should this be +1 Weal? | |
| 3 | ToD character sheet (`2d12-character-sheet-v2.typ`) | Still uses the old roll-under outcomes ("Success at a Cost", "Miss by 1–3") and *Momentum*. | |
| 4 | Adversaries §5 | Legacy P table stops at 5 players. This adventure extrapolates P = 14 for 6. | |
| 5 | Frontier Rules §4.1, §11 | The Dawn clock and Siege Until Dawn give no tick rate or conflict-ending result. Scene 7a uses a scenario ruling (racing clocks). | |
| 6 | Frontier Rules §11 | Duel of Wills and Estate Assault lost their special rules. Did ordinary compromise carry the scene? | |
| 7 | Frontier Rules §14 | Summon the Household covers retainers, donors and dependants. With Kennel and Guardians gone, there's no spend for a vampire's beasts or guardians. | |

### B9. Playtest Value rules

These are marked provisional in the source. Rate each one that came up.

| Rule | Came up? | Worked (1–5) | Notes |
|---|---|---|---|
| Woe-bought player dice at the Weal price (M3) | | | |
| Superiority marker and eligibility (M6) | | | |
| One pending Gain Position per side | | | |
| Area effects (Volley, Suppressing Fire) | | | |
| Bulwark Interpose / Hold the Line | | | |
| Self-Repair timing | | | |
| Named reserves and call windows | | | |
| Last Stand | | | |
| Deferred Special injuries (Feed, Shock Field) | | | |
| Default cypher action mapping and Ward token timing (A1) | | | |
| Encounter budget labels | | | |

## Part C: Player feedback

One copy per player. Circle or write a number: 1 = poor, 5 = excellent.

**Name / PC:** ____________________

### C1. Character creation

| Question | 1–5 | Comments |
|---|---|---|
| I understood how to build my character. | | |
| Beliefs, Goal and Instinct were worth the time. | | |
| My character could contribute in most scenes. | | |
| Which step took longest? | | |

### C2. Core play

| Question | 1–5 | Comments |
|---|---|---|
| Reading the Complication die was quick. | | |
| I understood what Power I had and what to buy. | | |
| Effort and Weal were worth spending. | | |
| Tags and compels changed my choices. | | |
| I earned and spent Tychē Points. | | |
| Complications felt fair and grounded in the fiction. | | |

### C3. Conflicts

| Question | 1–5 | Comments |
|---|---|---|
| Scripting three actions was interesting, not tedious. | | |
| I understood the interaction table (Attack/Defend/Feint/Maneuver). | | |
| Shared Disposition made sense. | | |
| Injury trades felt like a real choice. | | |
| Compromise outcomes were satisfying. | | |
| Conflicts took about the right amount of time. | | |

### C4. Investigation and items

| Question | 1–5 | Comments |
|---|---|---|
| I never felt stuck looking for a clue. | | |
| Choosing between Probe and Buy was a real decision. | | |
| Insight felt worth the cost. | | |
| Cyphers were fun to use. | | |

### C5. Setting

| Question | 1–5 | Comments |
|---|---|---|
| Day and night mattered. | | |
| The vampire rules felt dangerous and distinct. | | |
| The Frontier tone came through. | | |

### C6. Open questions

1. What was the best moment of the session?
2. Where did play slow down, and why?
3. Which rule did you have to ask about most?
4. Is there any rule you'd cut?
5. Would you play this system again? What would you want changed first?
