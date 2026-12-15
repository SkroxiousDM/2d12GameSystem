// =====================================================================
//  qr-sheet-style.typ — shared page style for the one-page player
//  quick-reference sheets (A4, one side). Uses the rulebook palette and
//  fonts from common.typ. Each sheet applies it with:
//      #show: qr-sheet.with(title: "...", subtitle: "...")
//  Standalone documents: core references are plain text, not @labels.
// =====================================================================

#import "common.typ": ink, ash, paper, tint, blood, ember, brass, dust, moon, body-font, display-font, symbol-font, diamond, print-mode, print-paper

#let qr-sheet(title: "", subtitle: "", embedded: false, body) = {
  // Included in the print edition, the book's own document title and author stay.
  show: it => if embedded { it } else {
    set document(title: "The 2d12 System · " + title, author: "SkroxiousDM",
      keywords: ("2d12", "quick reference", "player", "tabletop RPG"))
    it
  }
  set page(paper: if embedded and print-mode { print-paper } else { "a4" }, fill: paper, header: none,
    margin: (x: 11mm, top: 10mm, bottom: 11mm),
    footer: context {
      set text(font: display-font, size: 6.4pt, fill: dust, tracking: 0.1em)
      grid(columns: (1fr, auto, 1fr), align: (left, center, right),
        upper[The 2d12 System · Version 2],
        { diamond(size: 3.5pt, fill: brass); h(5pt); upper[Player Quick Reference]; h(5pt); diamond(size: 3.5pt, fill: brass) },
        upper[Full rules: Core Rulebook])
    },
    footer-descent: 35%)

  // Embedded in the core rulebook (Appendix C): list the sheet once in the contents
  // and the sheets keep their own section headings out of the book's outline.
  if embedded { place(top + left, hide(heading(level: 2, outlined: true)[#title])) }
  let grey = embedded and print-mode   // print edition: light grey bars, dark text
  let bar-bg = if grey { rgb("#d4d4d4") } else { blood }
  let bar-fg = if grey { rgb("#111111") } else { moon }

  set text(font: body-font, size: 8.4pt, fill: ink, lang: "en", region: "CA",
    number-type: "lining", hyphenate: false)
  set par(justify: false, leading: 0.44em, spacing: 0.62em)
  show "★": it => text(font: symbol-font, size: 0.85em, fill: ember, it)
  show "→": it => text(font: symbol-font, size: 0.85em, it)
  show strong: set text(weight: 700)
  show emph: set text(fill: ash)

  set list(marker: text(fill: blood, size: 0.65em, baseline: -0.12em)[◆], indent: 0.1em, body-indent: 0.45em, spacing: 0.42em)
  set enum(indent: 0.1em, body-indent: 0.45em, spacing: 0.42em,
    numbering: n => text(font: display-font, fill: blood, weight: 700, size: 0.9em)[#n.])

  show heading: set text(font: display-font, hyphenate: false)
  show heading: set par(justify: false)
  show heading.where(level: 2): it => block(above: 0.9em, below: 0.4em, sticky: true, width: 100%, {
    text(size: 10.2pt, fill: blood, weight: 700, upper(it.body))
    v(-8pt)
    grid(columns: (auto, 1fr), align: horizon, column-gutter: 3pt,
      diamond(size: 4pt, fill: brass), line(length: 100%, stroke: 0.6pt + brass))
  })

  set table(
    stroke: (x, y) => (bottom: 0.4pt + brass.lighten(35%)),
    fill: (x, y) => if y == 0 { bar-bg } else if calc.even(y) { tint } else { none },
    inset: (x: 3.6pt, y: 2.6pt),
  )
  show table: set text(size: 7.7pt, number-type: "lining", hyphenate: false)
  show table: set par(justify: false, leading: 0.38em)
  show table.cell.where(y: 0): set text(font: display-font, fill: if grey { bar-fg } else { paper }, size: 6.9pt, weight: 700, tracking: 0.03em)
  show table.cell.where(y: 0): set align(left + horizon)
  show table: it => block(above: 0.45em, below: 0.55em, it)

  // title band
  block(width: 100%, fill: bar-bg, inset: (x: 8pt, y: 6pt), radius: 2pt, below: 0.5em,
    grid(columns: (1fr, auto), align: (left + horizon, right + horizon),
      {
        text(font: display-font, size: 6.8pt, fill: if grey { rgb("#444444") } else { brass.lighten(40%) }, tracking: 0.25em, weight: 700)[THE 2D12 SYSTEM · PLAYER QUICK REFERENCE]
        v(-3pt)
        text(font: display-font, size: 17pt, fill: bar-fg, weight: 700, title)
      },
      text(font: body-font, size: 8.6pt, fill: bar-fg, style: "italic", subtitle)))

  // The sheets are laid out for A4. On US Letter in the print edition the page
  // is 18 mm shorter, so the body is scaled down to keep one sheet to one page.
  if embedded and print-mode and print-paper == "us-letter" {
    layout(size => scale(92%, reflow: true, block(width: size.width / 0.92, body)))
  } else { body }
}

// a boxed callout for the single line players must remember
#let keyline(body) = block(width: 100%, fill: tint, stroke: (left: 2.2pt + blood), inset: (x: 7pt, y: 5pt), above: 0.4em, below: 0.55em,
  text(font: display-font, size: 10pt, weight: 700, fill: ink, body))

// pointer line for material deliberately left off the sheet
#let pointer(body) = block(width: 100%, above: 1.1em, below: 0pt,
  text(size: 7.4pt, fill: dust, style: "italic", body))
