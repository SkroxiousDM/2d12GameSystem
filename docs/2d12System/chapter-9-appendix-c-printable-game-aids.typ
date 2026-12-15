#import "common.typ": *
#import "blank-adversary-card.typ": blank-adversary-card-grid
#import "generic-character-sheet-pages.typ": generic-character-sheet
#import "qr-sheet-core-resolution.typ": qr-core-resolution
#import "qr-sheet-conflicts.typ": qr-conflicts

#chapter("Printable Game Aids",
  [A two-page character sheet, two one-page player quick reference sheets and four blank adversary cards. Copy the pages you need. The adversary card fields follow Adversaries @adv-card; Threat always equals Grit.],
  numbered: false, label-text: "Appendix C")

// In the print edition each aid starts on a right-hand page, so a two-page aid
// prints on both sides of one sheet.
#let start-aid() = pagebreak(weak: true, to: if print-mode { "odd" } else { none })

// Generic character sheet: two pages
#start-aid()
#generic-character-sheet(embedded: true)

// Player quick reference sheets: one page each
#start-aid()
#qr-core-resolution(embedded: true)
#pagebreak(weak: true)
#qr-conflicts(embedded: true)

// Blank adversary cards: four cards on one portrait page
#start-aid()
== Blank Adversary Cards <app-blank-adversary-cards>
#blank-adversary-card-grid(
  (ink: ink, ash: ash, brass: brass, dust: dust, moon: moon, field-bg: paper.lighten(40%),
    body-font: body-font, display-font: display-font),
  height: 105mm, column-gutter: 5mm)
