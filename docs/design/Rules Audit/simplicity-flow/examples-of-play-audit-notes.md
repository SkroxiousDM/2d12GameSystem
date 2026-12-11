# Examples-of-play audit: worked examples against the rules as written

Status: applied on branch fix/core-action-sequence-priority-1 (2026-12-10), one commit per rulebook file: ac470aa (chapter-2.13), 4fcc38a (chapter-2.10), b542bf4 (Module D), 448cbdf (Module E.7). Not yet merged to main. The Priority 1 patches stay unapplied and still apply cleanly on top.

Rulings recorded: all findings, flag F1 and the optional additions (2026-12-10).

## Scope and baseline
- Scope: worked examples in the core rulebook and all its includes. Excluded: Testament of Dust, drafts, PDFs.
- Baseline: main at 4537df06f483511da9b405f27f07c416ffd9c966 plus `priority-1-action-sequence.patch` and `priority-1-action-sequence-addendum.patch` (review branch `fix/core-action-sequence-priority-1`).
- Patch: `examples-of-play-audit.patch`. Apply it after both Priority 1 patches. It also applies to main alone.
- Each example was checked for arithmetic, procedure and cross-references.

## Findings with proposed edits

### 1. Kade's Edge (§13)
- Location: chapter-2.13-example-of-play.typ, §13 setup and opening roll.
- Related passage: chapter-5.4 Furcifer playbook ("Mētis 2, plus 1 in Psychē or Sōma").
- Type: error (example contradicts character creation).
- Current wording: "(Mētis Edge 1)"; "3 − 1 Edge = 2 Mētis"; "spends another 2 Mētis".
- Problem: a Furcifer starts with Mētis Edge 2, so Edge 1 isn't possible.
- Proposed wording: "(Mētis Edge 2)"; "3 − 2 Edge = 1 Mētis"; "spends another 1 Mētis".
- Mechanical impact: Kade spends less Mētis. Other totals are unchanged.
- Ruling (2026-12-10): approved as proposed. Patch unchanged.

### 2. Alternative complication mitigation (§13)
- Location: §13, the alternative-complication bullet.
- Related passage: §2.6 (retain the Power needed for the agreed Effect; don't shrink it to pay for mitigation); P1 addendum order (Woe buyoff first, then post-success purchases).
- Type: error (procedure).
- Current wording: "Kade can give the GM 1 Woe to cancel it, spend 1 surplus Power to reduce it to nothing (leaving the clock one segment short), Resist it, or accept it."
- Problem: 4 Power and a 4-segment clock leave no surplus. Taking Power from the clock to mitigate is what §2.6 forbids.
- Proposed wording: "Kade first chooses whether to give the GM 1 Woe to cancel it. If he doesn't, all 4 Power stays reserved for the clock, so he has no surplus to mitigate with. He can then spend his second Effort (1 Mētis) for +1 Power and use it to reduce the complication to nothing, Resist it once, or accept it (@core-doubles)."
- Ruling (2026-12-10): approved. The order is Woe buyoff, then Effort, then Resist or accept. Patch unchanged.

### 3. Compel target (§13)
- Location: §13, the compel.
- Related passage: chapter 4 (a compel uses a tag, Scar, Belief or Instinct); Reckless Descriptor tags.
- Type: error (wrong target).
- Current wording: "the GM compels #emph[Reckless];:"
- Problem: Reckless is a Descriptor, not a tag. Its tag *First Into Trouble* has the compel "You enter danger before your allies are ready".
- Proposed wording: "the GM compels #emph[First Into Trouble], one of Kade's #emph[Reckless] tags:", and add (@core-tyche-points) after "the GM gains no Woe for it".
- Ruling (2026-12-10): approved as proposed. Patch unchanged.

### 4. Guards' stats (§13.1)
- Location: §13.1 setup and the second guard's Defend roll.
- Related passage: adversary ranks (Minor Best +3; Established Best +4).
- Type: error (impossible rating).
- Current wording: "The guards' Grit 5 and 3 give their side"; "The guard's Complication die shows 4 and its ordinary die 5; its Defend rating +4 gives 13."
- Problem: Grit 3 is a Minor adversary, whose Best rating is +3.
- Proposed wording: "The first guard is Established (Grit 5, Guard +1) and the second is Minor (Grit 3, Guard +0). Their Grit gives their side"; "The second guard's Complication die shows 4 and its ordinary die 6; its Best rating, Defend +3, gives 13."
- Mechanical impact: none. The total is still 13 and 4 < 6 is still a Failure with a Benefit.
- Possible readings: (a) recommended, change the die; (b) keep die 5 with Defend +3 for 12. Mira then wins by 3 for 3 Power, which leaves the guards at 4 and changes every later total.
- Ruling (2026-12-10): reading (a). Change the die as proposed. Patch unchanged.

### 5. Kade's tags (§13, §13.1)
- Location: §13 setup; §13.1 volley 1.
- Related passage: identity tags (Descriptor tags, Belief tags, and two Playbook options).
- Type: error (tag not on the character).
- Current wording: "His tags #emph[quiet boots] and #emph[knows this district]"; "plus 1 Tag Power from #emph[knows this district]".
- Problem: *knows this district* isn't one of Kade's tags.
- Proposed wording: use the Furcifer tag *I Belong Where No One Looks*, and call *quiet boots* his gear tag.
- Possible readings: (a) recommended, the Furcifer tag; (b) keep it and say it was bought with an Advance.
- Ruling (2026-12-10): reading (a). Use the Furcifer tag *I Belong Where No One Looks* and call *quiet boots* a gear tag. Patch unchanged.

### 6. Terror (§13, §13.1)
- Location: §13 spirit's lash; §13.1 aftermath.
- Related passage: §6.5 (fear is temporary and ends with its cause); status recording format.
- Type: error (wrong term; status not recorded in full).
- Current wording: "lashes out with #emph[terror −3];."; "Kade's #emph[terror] was treated once the spirit's influence ended (@core-treatment-healing)."
- Problem: "treated" is for lasting injuries. The status also had no scope or removal condition.
- Proposed wording: "lashes out with #emph[terror −3] --- personal status, tier 3 --- facing or acting against the spirit --- ends when the spirit's influence ends."; "Kade's #emph[terror −1] ended with the spirit's influence, its recorded removal condition (@core-rest-recovery)."
- Possible readings: (a) recommended, it ends with its cause; (b) an ally's routine care removes the last tier.
- Ruling (2026-12-10): reading (a). Patch unchanged.

### 7. Entangled notation (§10.6)
- Location: chapter-2.10-conflict-system.typ.
- Type: style (STYLE-GUIDE signed notation).
- Current wording: "#emph[Entangled] --- harmful status 2 ---"
- Proposed wording: "#emph[entangled −2] --- personal status, tier 2 ---"
- Ruling (2026-12-10): approved as proposed. Patch unchanged.

### 8. Module D event Condition
- Location: chapter-3-module-d-downtime.typ, worked example.
- Type: error (Condition has no rating or scope; it isn't applied to the roll).
- Current wording: "(#emph[Short-Handed];)"; "Brannock rolls Craft, the companion Helps"
- Proposed wording: "(#emph[short-handed 2], hindering Recuperate and Make)"; "Brannock rolls Craft with #emph[short-handed 2] hindering the roll (−2), the companion Helps"
- Decision needed: confirm rating 2 and the hindered activities. The roll result in the example isn't given as dice, so no totals change.
- Ruling (2026-12-10): rating 2, hindering Recuperate and Make, as proposed. Patch unchanged.

### 9. Module E.13 comparison sentence
- Location: chapter-3-module-e.7-favours.typ.
- Type: clarity (arithmetic).
- Current wording: "Without the evidence, the same total against 15 would produce 3 Power."
- Problem: 18 against 15 gives 2 Power. It's 3 only with the clerks' Tag Power.
- Proposed wording: "Without the evidence, the same total of 18 against 15 would produce 2 Power, or 3 with the clerks' Tag Power."
- Ruling (2026-12-10): approved as proposed. Patch unchanged.

## Flags (now patched after rulings)

### F1. Evidence lowering the target (E.13)
- Current wording: "The evidence lowers the Standard 15 target to Easy 12"
- Problem: §8 says a Truth doesn't change Difficulty by itself.
- Possible readings: (a) GM-set task difficulty under E.7 "adjusted by task difficulty"; (b) record the evidence as a Situational Condition 3 (same arithmetic); (c) keep Standard 15 (3 Power, 3 segments).
- Possible readings note: the "adjusted by task difficulty" wording is in E.10 World Turns, not E.7.
- Ruling (2026-12-10): reading (a).
- Patched wording: "The evidence is a Truth and doesn't change the Difficulty by itself, but with it in hand the GM judges the challenge an easier task and sets it at Easy 12 instead of Standard 15 (@mod-world-turns)."

### F2. Optional additions
- Ruling (2026-12-10): add all three.
- Kade's Critical Success (§13): "...for #strong[5 Power], and a flourish that fits what he buys: he moves so smoothly that not one floorboard creaks under him. The flourish adds no Effect of its own."
- First guard's volley 1 Maneuver (§13.1): "The first guard sidesteps along the wall to keep every way out of the yard in view. Its Complication die shows 6..."
- Discover answer (§13.1): "The answer identifies Tarin, but not what he's scripted to do."

## Verified correct
§2.1 modifier example (15); odds example (11+, 68.75%); Effort Level example; §2.6 mitigation example; dice-manipulation example; §5.1 stacking and Condition stacking examples; running-dry example; area examples (6 Disposition); Interpose example; Adversaries §9.8 against the Hound Pack, Knife in the Dark and Bounty Veteran cards; §13.1 setup (19 → 6, +2 = 8), rotation, volleys 1–3, the injury trade (tier 3 cancels 2) and the Significant compromise at 4 of 8; P1 §13.2 cases 1–4. Character Creation and Belief examples are narrative only.

## Checks performed
- `git apply --check` against main alone and after both Priority 1 patches: clean.
- Built the core rulebook with Typst (Python `typst` package) with all three patches applied: compiled with no errors. Spot-checked the edited text in the PDF text.
- All `@label` targets added by the patch (`core-doubles`, `core-tyche-points`, `core-rest-recovery`, `mod-world-turns`) exist.
- Rechecked after the rulings: the patch applies to main alone and after both Priority 1 patches, and the book compiles.

## Checks not performed
- Visual inspection of the rendered pages.
- The BIG sample Beliefs, Testament of Dust and draft files.
- Byte-size check of chapter-2.13 against the 28,000-byte recommendation.
