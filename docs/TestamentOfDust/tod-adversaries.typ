#import "tod-common.typ" : *

== 16. Frontier Adversaries
Use the core Adversaries chapter for Rank, Role, ordinary Human/Beast/Guardian packages, encounter preparation, shared Disposition, scripting, rotation, Boss Phases and the common Special procedures. This section supplies the Frontier-specific construction exceptions and entries relocated from core. It adds no new action, phase permission, discount or Special slot.

References to #emph[Core Adversaries] point to that chapter in The 2d12 System, not to a section of Frontier Rules. Last Stand and Fail-safe retain their separate core procedures (Core Adversaries §§7.1--7.2); a setting Special uses the deferred-injury procedure in Core Adversaries §7.3 only when its entry explicitly says so.

=== 16.1 Vampire Construction Exceptions
Build a vampire as a core adversary. Grit, Guard, Shrugs, ratings, Roles and Special limits come from the core Rank table. The values below are the Vampire Kind's additions and exceptions; they are not extra bonuses to apply on top of the card.

#figure(table(columns: (25%, 25%, 25%, 25%),
  table.header([Rank], [Power / weakness tags], [Starting Disposition bonus], [Introduction Woe]),
  [Minor], [3 / 1], [+0], [1],
  [Established], [4 / 1], [+2], [3],
  [Great], [5 / 2], [+4], [5],
  [Paramount], [5 / 2], [+6], [8],
))

The starting Disposition bonus (Frontier Rules §5.1) is added to the vampire's side's starting shared Disposition on top of Grit. Grit contributes to the side's shared starting Disposition; it is not a personal track. Introduction Woe is paid once, the first time the vampire appears in the campaign, not again for each encounter or new source fragment.

Frontier Rules §5.3 supplies tag examples. Apply Blood Debt (§5.4), killing methods (§8.1) and Sunlight Syndrome (§7.1) only in their stated scopes.

=== 16.2 Vampire Kind Package
- #strong[Hard to Kill.] Wounds don't destroy a vampire. Its physical statuses follow Core Rules §6.3 and §6.4, and Frontier Rules §5.2 covers its recovery and how it is destroyed. Sun-Sick follows §7.1.
- #strong[Blood Debt.] −1 on all its rolls at 4 segments, −2 at 5 (Frontier Rules §5.4). Each time it reaches tier 6 in a physical status, tick the clock (§5.2).
- #strong[Sun-Sick and killing methods] apply as written in Frontier Rules §7.1 and §8.1.
- #strong[Destroying a vampire.] Defeating a vampire side does not automatically wound or destroy its members. Within the established lethal stakes, name the target and follow the finishing procedure in Frontier Rules §5.2.
- #strong[Introduction Woe,] paid once, the first time it appears in the campaign: Minor 1, Established 3, Great 5, Paramount 8.
- #strong[Woe spends] (Presence, Summon the Household, Uncanny Speed, Blood Reserve; Frontier Rules §14) are open to every vampire and do not count against Specials.

#figure(table(columns: (22%, 8%, 70%),
  table.header([Special], [Woe], [Effect]),
  [Feed], [1], [After it wins a versus Attack in melee against a PC, record one deferred #emph[bled −2] application against that PC (Core Adversaries §7.3). Outside conflicts, #emph[bled −2] on the hit. It recovers 1 tier of physical status when used, not at deferred settlement.],
  [Unnatural Strength], [1], [+1 Power on a successful Attack. Outside conflicts, +2 tiers.],
  [Terrible Patience], [1], [Ignore one status or Blood Debt penalty for one roll.],
  [Fade], [2], [Create the Truth Deep Shadows. It may be gone when the light returns.],
  [Blood Price], [3], [Paramount only. Tick the campaign danger clock by 1 and restore 3 of its side's shared Disposition (up to the side's starting value).],
))

=== 16.3 Retainer-Clan Options
A retainer-clan adversary uses the core Human package and may select the following Specials within its normal Rank limit. These options do not replace Human Morale or grant Fanatic for free. A designated phased boss still follows the core phase-allocation and availability rules.

#figure(table(columns: (22%, 8%, 70%),
  table.header([Special], [Woe], [Effect]),
  [Shadow-meld], [0], [Retainer clan, once per scene. Step between shadows. May swap one revealed action for a Maneuver.],
  [Beast Form], [1], [Retainer clan. Attack becomes Best for the scene, and it gains the Beast package.],
))

Shadow-meld expressly permits changing a revealed action but does not permit actor reassignment, undoing resolved effects or cancelling independent actions retroactively. Beast Form retains its listed 1-Woe cost, scene duration and Beast package; the core fixed-category Desperate bonus does not move merely because this Special changes a rating.

=== 16.4 Using the Core Templates on the Frontier
The core Knife in the Dark can represent a retainer-clan human; its listed Dirty Trick, ratings, Grit and other mechanics do not change. Select additional clan options only through normal construction, not as free additions to the template. The Bounty Veteran's reputation tag may be described as #emph[a name the Kept know] on the Frontier; this reskins its listed reputation tag rather than adding another tag or bonus.
