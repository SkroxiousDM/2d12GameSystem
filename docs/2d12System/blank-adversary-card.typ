// =====================================================================
//  blank-adversary-card.typ — shared blank adversary card
//  Fields follow Adversaries @adv-card (The Card).
//  Used by:
//      blank-adversary-cards.typ                       (standalone A4 sheet)
//      chapter-9-appendix-c-blank-adversary-cards.typ  (core rulebook appendix)
//  Pass a palette dictionary so each document keeps its own colours and fonts:
//      (ink:, ash:, brass:, dust:, moon:, field-bg:, body-font:, display-font:)
// =====================================================================

#let _diamond(pal, size: 5pt) = box(baseline: -0.15em,
  polygon(fill: pal.brass, (0pt, size/2), (size/2, 0pt), (size, size/2), (size/2, size)))

#let _ornament-rule(pal) = block(width: 100%, spacing: 0pt,
  grid(columns: (1fr, auto, 1fr), align: horizon, column-gutter: 6pt,
    line(length: 100%, stroke: 0.5pt + pal.brass),
    { _diamond(pal, size: 3.5pt); h(3pt); _diamond(pal, size: 6pt); h(3pt); _diamond(pal, size: 3.5pt) },
    line(length: 100%, stroke: 0.5pt + pal.brass)))

// framed write-in box with a small capital label in its top-left corner
#let _wbox(pal, label) = box(width: 100%, height: 19pt, stroke: 0.55pt + pal.dust, fill: pal.field-bg, radius: 1pt,
  inset: (x: 2.5pt, y: 2pt),
  text(font: pal.display-font, size: 5.4pt, fill: pal.dust, weight: 700, tracking: 0.06em, upper(label)))

// write-on line with a bold label in front; label none gives a continuation line
#let _wline(pal, label) = block(height: 12pt, width: 100%, spacing: 0pt,
  align(bottom, grid(columns: (46pt, 1fr), column-gutter: 4pt, align: bottom,
    if label != none { text(weight: 700, size: 8pt, label) },
    line(length: 100%, stroke: 0.5pt + pal.ash))))

// one blank card
#let blank-adversary-card(pal, height: 85mm) = block(width: 100%, height: height, breakable: false, spacing: 0pt,
  stroke: 0.9pt + pal.ink, radius: 2pt, clip: true, {
  set text(font: pal.body-font, size: 8pt, fill: pal.ink, number-type: "lining", hyphenate: false)
  set par(justify: false, leading: 0.42em, spacing: 0.5em)
  let head(t) = text(font: pal.display-font, size: 8pt, fill: pal.moon, weight: 700, tracking: 0.08em, t)
  // name band
  block(width: 100%, spacing: 0pt, fill: pal.ink, inset: (x: 6pt, y: 4pt),
    grid(columns: (auto, 1fr, auto, 34pt), column-gutter: 5pt,
      align: (left + bottom, left + bottom, right + bottom, center + horizon),
      head[NAME], line(length: 100%, stroke: 0.5pt + pal.moon.darken(15%)), head[THREAT],
      box(width: 34pt, height: 16pt, fill: pal.field-bg, stroke: 0.6pt + pal.brass, radius: 1pt)))
  pad(x: 6pt, top: 4pt, bottom: 5pt, {
    // Kind · Rank · Role
    grid(columns: (1fr, 1fr, 1fr), column-gutter: 6pt,
      ..([Kind], [Rank], [Role]).map(l => grid(columns: (auto, 1fr), column-gutter: 3pt, align: bottom,
        pad(bottom: 1pt, text(size: 6.8pt, style: "italic", fill: pal.dust, l)),
        line(length: 100%, stroke: 0.5pt + pal.ash))))
    v(5pt)
    grid(columns: (1fr,) * 4, column-gutter: 4pt,
      ..([Grit], [Guard], [Shrugs / Bodies], [Armour]).map(l => _wbox(pal, l)))
    v(4pt)
    grid(columns: (1fr,) * 5, column-gutter: 4pt,
      ..([Attack], [Defend], [Feint], [Maneuver], [Other]).map(l => _wbox(pal, l)))
    v(3pt)
    _ornament-rule(pal)
    for l in ([Harm], [Power], [Weakness], [Kind traits], [Role trait],
              [Specials], none, none, [Tell], [Wants], none) { _wline(pal, l) }
  })
})

// four cards in a 2 × 2 grid
#let blank-adversary-card-grid(pal, height: 85mm, column-gutter: 7mm, row-gutter: 5mm) = grid(
  columns: (1fr, 1fr), column-gutter: column-gutter, row-gutter: row-gutter,
  ..range(4).map(_ => blank-adversary-card(pal, height: height)))
