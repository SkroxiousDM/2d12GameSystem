// =====================================================================
//  THE 2d12 SYSTEM, VERSION 2 — GENERIC CHARACTER SHEET
//  Setting-neutral core sheet (2 pages). No setting insert.
//  Built from: 2d12System/the-2d12-system-v2-core-rulebook.typ
//  Derived from TestamentOfDust/2d12-character-sheet-v2.typ (pages 1–2).
//
//  Matches Appendix C of the A4 print edition: greyscale, book fonts.
//
//  Compile with:
//      typst compile --root . --input print=true --input paper=a4 \
//        docs/2d12System/generic-character-sheet.typ
//  Fonts (free, Google Fonts / OFL): EB Garamond, Source Sans 3.
//  Symbols (★ ◆ ◈) fall back to DejaVu Sans.
// =====================================================================

#import "generic-character-sheet-pages.typ": generic-character-sheet

#generic-character-sheet(embedded: true)
