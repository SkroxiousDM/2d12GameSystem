// =====================================================================
//  THE 2d12 SYSTEM, VERSION 2 — BLANK ADVERSARY CARDS
//  One A4 landscape page with four blank adversary cards.
//  Fields follow Adversaries §2, The Card. The card itself lives in
//  blank-adversary-card.typ; the core rulebook prints the same cards
//  as Appendix C.
//  Styled to match docs/2d12System/generic-character-sheet.typ.
//
//  Compile with:
//      typst compile --root . docs/2d12System/blank-adversary-cards.typ
//  Fonts (free, Google Fonts / OFL): EB Garamond, Cinzel.
//  Symbols fall back to DejaVu Sans.
// =====================================================================
#import "blank-adversary-card.typ": blank-adversary-card-grid

// ---------------------------------------------------------------- palette (same as the character sheet)
#let ink      = rgb("#16130f")
#let ash      = rgb("#2a2420")
#let paper    = rgb("#f4eee2")
#let blood    = rgb("#7d1d1a")
#let brass    = rgb("#a4813f")
#let dust     = rgb("#6b5f52")
#let moon     = rgb("#e9dcc0")
#let field-bg = rgb("#faf6ee")

#let body-font    = ("EB Garamond", "Libertinus Serif", "DejaVu Serif")
#let display-font = ("Cinzel", "Libertinus Serif", "DejaVu Serif")
#let symbol-font  = ("DejaVu Sans",)

#let pal = (ink: ink, ash: ash, brass: brass, dust: dust, moon: moon, field-bg: field-bg,
  body-font: body-font, display-font: display-font)

#set document(
  title: "The 2d12 System · Version 2 — Blank Adversary Cards",
  author: "SkroxiousDM",
  keywords: ("2d12", "adversary", "stat block", "GM aid", "tabletop RPG"),
)

#set page(paper: "a4", flipped: true, fill: paper,
  margin: (x: 1.1cm, top: 1.0cm, bottom: 1.15cm),
  footer: context {
    set text(font: display-font, size: 6.5pt, fill: dust, tracking: 0.12em)
    grid(columns: (1fr, auto, 1fr), align: (left, center, right),
      upper[The 2d12 System · Version 2],
      text(font: symbol-font, size: 0.85em, fill: brass)[◆],
      upper[Blank Adversary Cards · 2026-12-11])
  },
  footer-descent: 30%)

#set text(font: body-font, size: 8pt, fill: ink, lang: "en", region: "CA",
  number-type: "lining", hyphenate: false)
#set par(justify: false, leading: 0.42em, spacing: 0.5em)

#let diamond(size: 5pt) = box(baseline: -0.15em,
  polygon(fill: brass, (0pt, size/2), (size/2, 0pt), (size, size/2), (size/2, size)))

// ---------------------------------------------------------------- title band
#grid(columns: (auto, 1fr, auto), align: (left + bottom, left + bottom, right + bottom), column-gutter: 8pt,
  text(font: display-font, size: 17pt, fill: ink, weight: 900, tracking: 0.02em)[Adversary Cards],
  pad(bottom: 2.5pt, text(font: display-font, size: 7.5pt, fill: blood, weight: 700, tracking: 0.25em)[THE 2D12 SYSTEM]),
  pad(bottom: 2.5pt, text(size: 7pt, style: "italic", fill: dust)[Fields follow Adversaries §2, The Card. Threat equals Grit.]))
#v(1pt)
#block(width: 100%, spacing: 0pt,
  grid(columns: (1fr, auto, 1fr), align: horizon, column-gutter: 6pt,
    line(length: 100%, stroke: 0.5pt + brass),
    { diamond(size: 3.5pt); h(3pt); diamond(size: 6pt); h(3pt); diamond(size: 3.5pt) },
    line(length: 100%, stroke: 0.5pt + brass)))
#v(5pt)

// ---------------------------------------------------------------- four cards, 2 × 2
#blank-adversary-card-grid(pal)
