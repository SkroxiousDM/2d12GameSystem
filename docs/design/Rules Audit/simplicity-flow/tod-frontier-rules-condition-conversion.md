# Testament of Dust: Scene Truths converted to Situational Conditions

Resolves the "Scene Truths carry numeric modifiers" query in `tod-frontier-rules-citation-check.md` by author ruling: convert them to Situational Conditions (Core Rules §5.2).

## Conversion rule

Core Rules §5.2 adds the highest relevant helpful rating and subtracts the highest relevant harmful rating on a roll. One Difficulty step is 3 points. Each "+1 step Difficulty" therefore becomes a harmful Condition of rating 3. "One step easier" becomes a helpful Condition of rating 3. This keeps the old numbers. Creating a Condition costs 2 Power per rating (Core Rules §10.6).

## Converted entries

| Old Truth | Old effect | Now |
|---|---|---|
| Moonlit | Stealth harder for everyone | *moonlit 1* (rating assumed, see query) |
| Moonless | +1 step to Notice | *moonless 3* |
| Warded Village | +1 step to Stealth | *armed and watching 3*; the Truth keeps the believer text |
| Frightened Villagers | +1 step to Persuade | *frightened villagers 3* |
| Feared and Despised | +1 step to social rolls with humans | *feared and despised 3* |
| Coveted | social rolls one step easier | *coveted 3*, helpful |
| Thick Mist | +1 step to Shoot and Notice | *thick mist 3* |
| Dust Storm | +1 step to Ride, Shoot and Notice | *dust storm 3* |
| Hostile Crowd | social rolls harder | *hostile crowd 1* (rating assumed, see query) |
| False Dawn | vampires take −1 on all rolls | *false dawn 1*; Sun-Sick gain stays |

The rank 2 sentence was already removed in the citation-check commit.

## Left as Truths

Custom of Invitation, Their Own House, Guardian Machines, Blood on the Air, Merciless Sun, Overcast and Sunlit. They change no roll. Sun-Sick gains come from §7.1, not from the Truth.

## Editorial queries

### Editorial query: Ratings with no source number
- Location: §13, *moonlit 1* and *hostile crowd 1*.
- Type: mechanical impact
- Problem: the old text said only "harder", with no number. Rating 1 is the smallest Condition and is my placeholder.
- Decision needed: confirm 1, or give another rating.

### Editorial query: Step equals 3 points
- Location: §13.
- Type: mechanical impact
- Problem: a rating of 3 matches the old step in size. Core playtest notes flag Condition accumulation, and a rating of 3 is large next to the usual 1 to 2.
- Decision needed: keep 3, or lower to 2.

### Editorial query: Cypher and other cross-references
- Location: §9.1 cypher 3 (*Mist grenade*), §10.1, other chapters.
- Type: reference
- Problem: cypher 3 creates *Thick Mist* and now creates *thick mist 3*, which costs 6 Power under core Create pricing. Cypher tiers are not priced that way. Other chapters may cite the old Truth names.
- Decision needed: confirm the cypher reading. The other chapters are handled in later passes.

## Checks

Done: read Core Rules §5.2 headings and the §8 and §10.6 text. Not done: Typst build, the full §5.2 text beyond the rating rule, other chapters' references.
