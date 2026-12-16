
#pagebreak()

// =====================================================================
//  PAGE 3 — FRONTIER INSERT
// =====================================================================
#title-band([INSERT], [Testament of Dust], text(font: display-font, size: 8pt, fill: dust, tracking: 0.1em)[USE WITH FRONTIER RULES · CH. II])

#grid(columns: (1fr, 1fr), column-gutter: 14pt,
  // ---------- left
  {
    sec([Frontier Skills], sub: [replace the generic list on page 1])
    note[
      *Sōma* Athletics · Brawl · Fight · Endure · *Frontier* \
      *Mētis* Shoot · Stealth · *Ride* · Craft \
      *Psychē* Notice · Investigate · *Old Lore* · *Science* · Medicine · Deceive \
      *Pneuma* Will · Persuade · Intimidate · Empathy · *Occult* \
      #text(fill: dust)[Renamed: Survival → Frontier · Drive/Pilot → Ride · Lore → Old Lore · Tech → Science · Arcana → Occult. If Science and Occult both fit, choose one and keep it for that device or effect for the scene.]
    ]

    sec([Frontier Playbook])
    set text(size: 7.2pt)
    grid(columns: (1fr, 1fr, 1fr), row-gutter: 6pt, column-gutter: 4pt,
      ..("Sellsword", "Stalker", "Frontier Doctor", "Broker", "Rider", "Occultist", "Mutant", "Cyborg Hunter").map(p => [#cb() #p]))
    v(4pt)
    grid(columns: (auto, 1fr), column-gutter: 6pt, align: horizon,
      lbl(fill: ink, size: 6.5pt)[Wealth],
      [#cb() _broke_ #h(4pt) #cb() _a few marks_ #h(4pt) #cb() _a fat purse_ #h(4pt) #cb() _a lord's bounty_])

    sec([Bled], sub: [physical injury from blood loss · Frontier §6])
    grid(columns: (auto, auto, 1fr), column-gutter: 6pt, align: (left + top, left, left + bottom),
      pad(top: 1pt, lbl(fill: ink, size: 6.5pt)[Bled]), tiers(), wline(label: [By], lw: 14pt))
    v(3pt)
    note(size: 6.5pt)[Resist with *Sōma* when blood is taken, unless it's an accepted payment. A donation or a measured feeding is _Bled −1_; a hard feeding is an Attack. Bled hinders Sōma and Mētis activity like any harmful status. At tier 6 follow Core Rules §6.3 and §6.4; no Dying clock unless lethal stakes are established.

    *Recovery* (once blood loss stops): tier 1 clears after a full night's safe rest with food and water. Tiers 2–5: appropriate care and a full day's safe rest remove 1 tier. Tier 6 needs definitive care first (Core Rules §6.7). Restoring pools doesn't remove Bled.

    *Transfusion* (willing donor and kit): definitive care for Bled at tier 6. Lower tiers use ordinary treatment (Core Rules §6.6).]
  },
  // ---------- right
  {
    sec([Afflicted Blood], sub: [dhampirs])
    [#cb() #text(weight: 700)[This character has afflicted blood] #h(4pt) #text(size: 6.5pt, style: "italic", fill: dust)[(_Carries Her Mother's Blood_)]]
    v(5pt)
    grid(columns: (52pt, auto), column-gutter: 6pt, align: horizon,
      text(font: display-font, size: 9pt, fill: blood, weight: 700)[Sun-Sick], tiers())
    v(2pt)
    rows-table((1fr, 40pt, 40pt), ([Direct sun, Day Truth], [Dhampir], [Vampire]), (
      ([Direct sun, at the start of each scene], [+1], [+2]),
      ([_Merciless Sun_], [+2], [+3]),
      ([Heavy overcast, per scene], [+0], [+1]),
      ([_Sunlit_ room or _False Dawn_, per exchange], [+1], [+1]),
    ), size: 6.7pt, inset: (x: 3pt, y: 2.8pt))
    note(size: 6.5pt)[Resist with *Sōma*; a wide hat, dark cloak or partial shade is +1 Sōma Edge. At tier 1 or higher, abilities that heal the afflicted don't work. A full scene in shade or darkness removes 2 tiers; night clears it. At tier 6 follow Core Rules §6.3 and §6.4; removal from the sun stops further harm. A vampire at tier 4+ also gains _burning −1_ each scene in the sun, and a full day of direct sun at tier 5+ is a killing method. Frontier Rules §7.1.]
    v(3pt)
    grid(columns: (52pt, auto), column-gutter: 6pt, align: horizon,
      text(font: display-font, size: 9pt, fill: blood, weight: 700)[Thirst], tiers(from: 0))
    v(2pt)
    rows-table((1fr, 34pt), ([Trigger], [Thirst]), (
      ([Fresh blood spilled nearby in the scene], [+1]),
      ([Taken Out, or a pool drops to 2 or less], [+1]),
      ([Use a ★ blood ability marked _Thirst_], [+1]),
      ([Accept a Thirst compel (gain Tychē)], [+1]),
      ([A full night of rest], [−1]),
      ([Animal blood (a scene)], [−1]),
      ([A cup or so of human blood (a scene)], [−2]),
      ([Half a litre or more of human blood], [Clear\*]),
    ), size: 6.7pt, inset: (x: 3pt, y: 2.8pt))
    text(size: 6.4pt)[*0–2* no effect · *3–4* −1 Pneuma rolls when blood is visible; others notice · *5* each scene with a bleeding human, Resist with Pneuma or move toward them · *6* Blood Crisis: feed from the nearest source this scene, or refuse, collapse (Taken Out) and gain a Pneuma Scar; then Thirst drops to 3. #text(fill: dust)[\*If taken by force, gain a Pneuma Scar the first time (_I've tasted it_).]]

    sec([Killing Methods & Gear], sub: [load in brackets])
    set text(size: 6.8pt)
    grid(columns: (1fr, 1fr), row-gutter: 6pt, column-gutter: 6pt,
      [#cb() Wooden stake (0) · _stake_], [#cb() Silver-edged blade (1) · _silvered_],
      [#cb() Charms (1) · believers only], [#cb() Steel neck guard (1) · _Armour 1_ vs. bites],
      [#cb() Crossbow & wooden bolts (1) · _bolts are stakes_], [#cb() Laser rifle (2) · depl. 1 in d12],
      [#cb() Long cloak & wide hat (1) · vs. Sun-Sick], [#cb() Signal mirrors (1) · _Sunlit_],
      [#cb() True-light lamp (1) · _False Dawn_], [#cb() Transfusion kit (1) · transfusion],
      [#cb() Cyborg horse (0) · _tireless_], [])

    sec([Destroying a Vampire], sub: [Frontier §5.2, §8.1])
    note(size: 6.5pt)[*Staking:* a Maneuver for 3 Power creates _staked_; it can't act or recover while the stake remains. A stake is not a killing method. *Killing methods:* beheading, fire against a vampire at physical tier 6, a full day of direct sun. *Finishing* (Core Rules §10.12): the winning side needs lethal stakes, announced before the roll, and a killing method. One roll against *Standard 15 + Guard*. On a failure the vampire survives; no repeat without changed circumstances. *Hard to Kill:* at physical tier 6 a vampire is Taken Out, not dead, and its Blood Debt ticks.]
  })

#grid(columns: (1fr, 1fr), column-gutter: 14pt,
  {
    sec([Day & Night], sub: [every scene has a time Truth])
    note(size: 6.5pt)[*Day:* direct sun gives vampires and dhampirs _Sun-Sick_; vampires keep indoors but aren't helpless. *Dusk:* one scene; vampires come out. *Night:* vampires and dhampirs ignore darkness Truths; the GM can use vampire Woe spends. *Dawn:* one scene; any vampire still in direct light at its end gains _Sun-Sick_ 2. *Dawn clock:* 6 or 8 segments, a core progress clock; when it fills, the scene becomes Dawn (Frontier Rules §4).]
  },
  {
    sec([Bounties & Contracts])
    for l in ([Quarry], [Patron / village], [Fee · proof required], [Deadline · rivals]) { wline(label: l, h: 16pt) }
  })
#v(6pt)
#grid(columns: (1fr, 1fr), column-gutter: 14pt,
  {
    sec([Campaign Truths], sub: [agreed at session zero])
    for n in range(1, 6) {
      block(height: 16pt, spacing: 0pt, grid(columns: (11pt, 1fr), align: bottom,
        text(font: display-font, size: 9pt, fill: blood, weight: 700, str(n)), line(length: 100%, stroke: 0.5pt + ash)))
    }
  },
  {
    sec([Vampire Encountered], sub: [known tags, weaknesses, killing methods])
    wline(label: [Name · rank], h: 16pt)
    lines(4, h: 16pt)
  })

#sec([Frontier Notes])
#block(height: 1fr, width: 100%, spacing: 0pt, layout(size => lines(int(size.height / 16pt), h: 16pt)))

