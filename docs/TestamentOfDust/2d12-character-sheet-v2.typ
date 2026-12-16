// =====================================================================
//  THE 2d12 SYSTEM, VERSION 2 — TESTAMENT OF DUST CHARACTER SHEET
//  Generic core sheet (2 pages) + Frontier insert (1 page)
//  Pages 1–2: 2d12System/generic-character-sheet-pages.typ (edit the core
//  pages there, so this sheet always matches the core rules).
//  Page 3: tod-character-sheet-page.typ (built from the Frontier Rules in
//  TestamentOfDust/testament-of-dust-v2-setting-book.typ).
//
//  Compile with:
//      typst compile --root . docs/TestamentOfDust/2d12-character-sheet-v2.typ
//  Fonts (free, Google Fonts / OFL): EB Garamond, Cinzel.
//  Symbols (★ ◆ ◈) fall back to DejaVu Sans.
// =====================================================================

#import "../2d12System/generic-character-sheet-pages.typ": generic-character-sheet

#generic-character-sheet(
  doc-title: "The 2d12 System · Version 2 — Character Sheet",
  doc-keywords: ("2d12", "character sheet", "Testament of Dust", "tabletop RPG"),
  footer-label: [Character Sheet · 2026-12-15],
  // Evaluate the Frontier insert with the sheet helpers in scope.
  insert: helpers => eval(read("tod-character-sheet-page.typ"), mode: "markup", scope: helpers),
)
