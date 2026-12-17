// =====================================================================
//  common.typ — shared definitions and style for The 2d12 System
//
//  In every file that needs a helper (chapter(), sidebar(), colours...):
//      #import "common.typ": *
//  In the ROOT file only, apply the page and text style once:
//      #show: apply-style
//  Set and show rules in the root file already reach every #include'd
//  chapter, so chapter files must NOT repeat them.
//  #set document(...) must stay in the root file.
// =====================================================================

// ---------------------------------------------------------------- print mode
// Print edition: compile with  --input print=true  (see scripts/build-print-pdf.sh)
//   --input paper=a4             page size (A4 only, the default)
// Print mode uses a greyscale palette on white paper, drops the dark
// full-page fills, widens the inside (binding) margin for duplex printing,
// starts each chapter on a right-hand page and omits art placeholders.
#let print-mode  = sys.inputs.at("print", default: "false") == "true"
#let print-paper = sys.inputs.at("paper", default: "a4")
#assert(print-paper == "a4", message: "The print edition is A4 only (paper=a4).")

// ---------------------------------------------------------------- palette
#let ink      = if print-mode { rgb("#111111") } else { rgb("#1c1f24") }   // charcoal
#let ash      = if print-mode { rgb("#333333") } else { rgb("#343a42") }   // slate
#let paper    = if print-mode { rgb("#ffffff") } else { rgb("#f4eee2") }   // bleached bone
#let tint     = if print-mode { rgb("#efefef") } else { rgb("#edf0f3") }   // table zebra
#let blood    = if print-mode { rgb("#2b2b2b") } else { rgb("#2d4a66") }   // primary accent (navy)
#let ember    = if print-mode { rgb("#4a4a4a") } else { rgb("#3f6a8f") }   // secondary accent (steel blue)
#let brass    = if print-mode { rgb("#7a7a7a") } else { rgb("#8d99a6") }   // rules and ornaments (pewter)
#let dust     = if print-mode { rgb("#555555") } else { rgb("#68707a") }   // muted text
#let moon     = if print-mode { rgb("#ffffff") } else { rgb("#eef1f4") }   // light text on dark pages
#let azure    = if print-mode { rgb("#6b6b6b") } else { rgb("#5183ad") }   // second cover die
// Dark-surface pair: the cover, chapter dividers and sidebars are dark with
// light text on screen. In print they are white with dark text.
#let dark-bg  = if print-mode { rgb("#ffffff") } else { ink }
#let on-dark  = if print-mode { rgb("#111111") } else { moon }
#let art-root = if print-mode { "/build/print-art/" } else { "art/" }

#let body-font    = ("EB Garamond", "Libertinus Serif", "DejaVu Serif")
#let display-font = ("Source Sans 3", "Libertinus Serif", "DejaVu Serif")
#let symbol-font  = ("DejaVu Sans",)

// ---------------------------------------------------------------- metadata
#let book-title    = "The 2d12 System"
#let book-subtitle = "Version 2"
#let book-kind     = "Core Rulebook"
#let book-tagline  = "A setting-neutral game of driven characters,\ntactical commitments and consequential success."
#let book-motto    = "One roll, many outputs. Roll 2d12 + Skill + Modifiers vs. Difficulty."
#let book-author   = "SkroxiousDM"
#let book-date     = datetime.today(offset: -6)

// ---------------------------------------------------------------- playbook art
// full-figure ink-and-watercolour vignettes, toned to the page parchment
#let playbook-art(file, alt) = block(width: 100%, above: 0.6em, below: 0.9em, breakable: false,
  align(center, image(art-root + "playbooks/" + file, width: 100%, alt: alt)))

// playbook header: art set beside the quote, stats and tags (single-column pages)
#let playbook-art-side(file, alt, body, dir: art-root + "playbooks/generic/") = grid(columns: (1fr, 33%), column-gutter: 6mm, align: (top, center + horizon),
  body, image(dir + file, width: 100%, alt: alt))

// ---------------------------------------------------------------- placeholder art
// art-fill(brief): a labelled art box that fills the rest of the current
// column or page. It draws nothing when less than `min` space is left, so a
// chapter that grows simply loses its placeholder. Replace with real art later.
#let art-fill(brief, min: 4.5cm) = if print-mode { none } else { block(width: 100%, height: 1fr, above: 1em, below: 0pt,
  layout(size => if size.height < min { none } else {
    rect(width: 100%, height: 50%, radius: 2pt, fill: tint,
      stroke: (paint: brass, thickness: 0.8pt, dash: "dashed"),
      align(center + horizon, block(width: 80%, {
        set par(justify: false)
        text(font: display-font, size: 8pt, fill: dust, tracking: 0.3em, weight: 700)[ART PLACEHOLDER]
        v(4pt)
        text(size: 10pt, fill: ash, style: "italic", brief)
      })))
  })) }

// ---------------------------------------------------------------- ornaments
#let diamond(size: 5pt, fill: brass) = box(baseline: -0.15em,
  polygon(fill: fill, (0pt, size/2), (size/2, 0pt), (size, size/2), (size/2, size)))

#let ornament-rule(width: 100%, color: brass) = block(width: width, spacing: 0pt,
  grid(columns: (1fr, auto, 1fr), align: horizon, column-gutter: 6pt,
    line(length: 100%, stroke: 0.5pt + color),
    { diamond(size: 4pt, fill: color); h(3pt); diamond(size: 7pt, fill: color); h(3pt); diamond(size: 4pt, fill: color) },
    line(length: 100%, stroke: 0.5pt + color)))

// a d12 face: a regular pentagon with a number in it
#let d12-face(r: 2cm, fill: blood, num: "12", stroke: 1.2pt + brass) = box(width: 2*r, height: 2*r, {
  let pts = range(5).map(i => { let ang = -90deg + i * 72deg; (r + r * calc.cos(ang), r * 1.1 + r * calc.sin(ang)) })
  place(polygon(fill: fill, stroke: stroke, ..pts))
  place(center + horizon, dy: 0.12 * r, text(font: display-font, size: r * 0.62, weight: 700, fill: moon, number-type: "lining", num))
})

// ---------------------------------------------------------------- page frame
#let running-header = context {
  let chs = query(heading.where(level: 1).before(here()))
  // a level-1 heading set on an ordinary page (the Author's note) carries its own title: no running header
  let opens-here = query(heading.where(level: 1)).any(h => h.location().page() == here().page())
  if chs.len() > 0 and not opens-here {
    let ch = chs.last()
    set text(font: display-font, size: 7.5pt, fill: dust, tracking: 0.12em)
    grid(columns: (1fr, auto), align: (left + bottom, right + bottom),
      upper(book-title + " · Core Rulebook"),
      upper(if ch.numbering != none { [Chapter #numbering(ch.numbering, ..counter(heading).at(ch.location()).slice(0, 1)) · ] } + ch.body))
    v(-5pt)
    line(length: 100%, stroke: 0.4pt + brass)
  }
}
#let running-footer = context {
  set text(font: display-font, size: 8.5pt, fill: blood)
  align(center, { diamond(size: 4pt, fill: brass); h(8pt); counter(page).display("1"); h(8pt); diamond(size: 4pt, fill: brass) })
}

// ---------------------------------------------------------------- helpers
#let horizontalrule = v(0.6em) + ornament-rule(width: 40%) + v(0.6em)

#let sidebar(title, body) = block(width: 100%, breakable: false, inset: 10pt, radius: 1pt,
  fill: dark-bg, stroke: if print-mode { 0.9pt + ink } else { 0.8pt + brass }, spacing: 1.2em, {
    set text(fill: on-dark, size: 9.6pt)
    show strong: set text(fill: on-dark)
    show emph: set text(fill: on-dark.darken(8%))
    text(font: display-font, fill: if print-mode { ink } else { brass }, size: 10pt, weight: 700, tracking: 0.08em, upper(title))
    v(4pt)
    body
  })

// four-field special ability: Trigger, Cost, Benefit, Limit (Generic Playbooks §1.2)
#let ability(trigger: [], cost: [], benefit: [], limit: []) = {
  let field(label, body) = block(spacing: 0.4em, [#strong[#label:] #body])
  field("Trigger", trigger)
  field("Cost", cost)
  field("Benefit", benefit)
  field("Limit", limit)
}

// mini table of contents for a chapter divider (level-2 headings in this chapter)
#let chapter-contents = context {
  let nxt = query(heading.where(level: 1).after(here()))
  let sel = heading.where(level: 2).after(here())
  if nxt.len() > 0 { sel = sel.before(nxt.first().location(), inclusive: false) }
  let hs = query(sel).filter(h => h.outlined)
  if hs.len() > 0 {
    set text(font: display-font, size: 8.6pt, fill: on-dark.darken(10%), tracking: 0.02em)
    set par(justify: false, leading: 0.55em)
    let entries = hs.map(h => link(h.location(), grid(columns: (1fr, auto), column-gutter: 6pt,
      h.body, text(font: body-font, size: 9.5pt, fill: brass, number-type: "lining", str(counter(page).at(h.location()).first())))))
    let half = calc.ceil(entries.len() / 2)
    grid(columns: (1fr, 1fr), column-gutter: 1.2cm, row-gutter: 6pt,
      stack(spacing: 6.5pt, ..entries.slice(0, half)),
      stack(spacing: 6.5pt, ..entries.slice(half)))
  }
}

// full-page chapter divider; the chapter's content starts on the next page
#let chapter(title, blurb, epigraph: none, numbered: true, label-text: none, ref-label: none) = {
  pagebreak(weak: true, to: if print-mode { "odd" } else { none })
  page(fill: dark-bg, header: none, footer: none, margin: (x: 2.2cm, top: 2.6cm, bottom: 0cm))[
    #set text(fill: on-dark)
    #if print-mode { place(bottom + left, line(length: 100%, stroke: 1.2pt + ink)) } else { place(bottom + left, dx: -2.2cm, rect(width: 21.59cm, height: 0.9cm, fill: blood)) }
    #place(top + right, dx: 0.9cm, dy: -1.4cm, d12-face(r: 1.3cm, fill: ash, stroke: 0.8pt + brass))
    #v(1.4cm)
    #if label-text != none {
      align(center, text(font: display-font, size: 11pt, fill: brass, tracking: 0.35em, weight: 700, upper(label-text)))
      v(14pt)
    }
    #{
      let h = heading(level: 1, numbering: if numbered { "I" } else { none }, outlined: true, title)
      if ref-label != none [#h#label(ref-label)] else { h }
    }
    #v(14pt)
    #align(center, ornament-rule(width: 55%))
    #v(16pt)
    #align(center, block(width: 82%, {
      set par(justify: false, leading: 0.7em)
      text(size: 11.5pt, style: "italic", fill: on-dark.darken(6%), blurb)
    }))
    #if epigraph != none {
      v(12pt)
      align(center, block(width: 70%, text(size: 9.5pt, fill: brass, epigraph)))
    }
    #v(1.1cm)
    #block(width: 100%, inset: (x: 0.4cm), {
      align(center, text(font: display-font, size: 8pt, fill: brass, tracking: 0.3em, weight: 700)[IN THIS CHAPTER])
      v(10pt)
      chapter-contents
    })
  ]
}

// plain text of a content value (used by the cross-reference rule)
#let _plain-text(c) = if type(c) == str { c } else if c.has("text") { c.text } else if c.has("children") { c.children.map(_plain-text).join() } else if c.has("body") { _plain-text(c.body) } else { " " }

// ---------------------------------------------------------------- style
// Apply once in the root file with:  #show: apply-style
#let apply-style(body) = {
  // base text
  set text(font: body-font, size: 12pt, fill: ink, lang: "en", region: "CA",
    hyphenate: true, number-type: "old-style")
  set par(justify: true, leading: 0.62em, spacing: 0.95em)
  show "★": it => text(font: symbol-font, size: 0.85em, fill: ember, it)
  show "◆": it => text(font: symbol-font, size: 0.85em, fill: brass, it)
  show "◈": it => text(font: symbol-font, size: 0.9em, fill: blood, it)
  show "→": it => text(font: symbol-font, size: 0.85em, it)
  show "✓": it => text(font: symbol-font, size: 0.85em, it)
  show "✗": it => text(font: symbol-font, size: 0.85em, it)

  set list(marker: (text(fill: blood, size: 0.7em, baseline: -0.15em)[◆], text(fill: brass)[–]), indent: 0.4em, body-indent: 0.55em, spacing: 0.75em)
  set enum(indent: 0.3em, body-indent: 0.5em, spacing: 0.75em, numbering: n => text(font: display-font, fill: blood, weight: 700, size: 0.85em)[#n.])
  show strong: set text(fill: ink.lighten(0%), weight: 700)
  show emph: set text(fill: ash)

  // page frame
  set page(paper: if print-mode { print-paper } else { "a4" }, fill: paper,
    margin: if print-mode { (top: 18mm, bottom: 18mm, inside: 24mm, outside: 14mm) } else { (top: 16mm, bottom: 16mm, inside: 16mm, outside: 16mm) },
    header: running-header, footer: running-footer, header-ascent: 5mm, footer-descent: 5mm)

  // headings
  set heading(numbering: none)
  show heading: set text(font: display-font, hyphenate: false)
  show heading: set par(justify: false)

  // level 1 is only produced by chapter(), which styles it on the divider page
  show heading.where(level: 1): it => block(width: 100%, spacing: 0pt, {
    set align(center)
    if it.numbering != none {
      text(size: 11pt, fill: brass, tracking: 0.35em, weight: 700)[#upper[Chapter] #counter(heading).display("I")]
      v(14pt)
    }
    text(size: 30pt, fill: on-dark, weight: 700, tracking: 0.04em, it.body)
  })

  show heading.where(level: 2): it => block(above: 1.6em, below: 0.85em, sticky: true, width: 100%, {
    text(size: 15pt, fill: blood, weight: 700, it.body)
    v(-7pt)
    grid(columns: (auto, 1fr), align: horizon, column-gutter: 4pt,
      diamond(size: 5pt, fill: brass), line(length: 100%, stroke: 0.7pt + brass))
  })
  show heading.where(level: 3): it => block(above: 1.3em, below: 0.6em, sticky: true,
    text(size: 11.5pt, fill: ash, weight: 700, tracking: 0.02em, it.body))
  show heading.where(level: 4): it => block(above: 1.1em, below: 0.5em, sticky: true,
    text(font: body-font, size: 11pt, style: "italic", fill: blood, weight: 700, it.body))

  // cross-references: `@label` to a typed-number heading prints "§" plus the
  // heading's own number (e.g. "§10.6"); `@a[§§]` sets the sign, `@b[]` drops it.
  show ref: it => {
    let el = it.element
    if el != none and el.func() == heading and el.numbering == none {
      let num = _plain-text(el.body).split(" ").first().trim(".", at: end)
      let sup = if it.supplement == auto { [§] } else { it.supplement }
      link(el.location(), [#sup#num])
    } else { it }
  }

  // tables
  show figure.where(kind: table): set block(breakable: false)
  show figure.where(kind: table): set align(left)
  show figure: set block(breakable: false, above: 0.9em, below: 1.1em)
  set table(
    stroke: (x, y) => (
      top: if y == 0 { 1pt + blood } else { none },
      bottom: 0.4pt + brass.lighten(35%),
    ),
    fill: (x, y) => if y == 0 { if print-mode { rgb("#d4d4d4") } else { blood } } else if calc.even(y) { tint } else { none },
    inset: (x: 5pt, y: 4.2pt),
  )
  show table: set text(size: 8.9pt, number-type: "lining", hyphenate: false)
  show table: set par(justify: false, leading: 0.5em)
  show table.cell.where(y: 0): set text(font: display-font, fill: if print-mode { ink } else { paper }, size: 7.8pt, weight: 700, tracking: 0.03em)
  show table.cell.where(y: 0): set align(left + horizon)
  show table.hline: none

  // quotes
  show quote.where(block: true): it => block(width: 100%, inset: (left: 12pt, right: 8pt, y: 7pt),
    stroke: (left: 2.2pt + blood), fill: tint.lighten(30%), spacing: 1em,
    text(style: "italic", fill: ash, it.body))

  body
}