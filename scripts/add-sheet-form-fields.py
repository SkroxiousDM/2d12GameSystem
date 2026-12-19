#!/usr/bin/env python3
"""Add fillable form fields to a compiled character-sheet PDF.

The Typst source marks each field with a <sheet-field> metadata record when
compiled with --input fields=true (see docs/2d12System/generic-character-sheet-pages.typ).
Usage:
    typst query --root . --input print=true --input paper=a4 --input fields=true \\
        docs/2d12System/generic-character-sheet.typ '<sheet-field>' --field value > fields.json
    python3 scripts/add-sheet-form-fields.py in.pdf fields.json out.pdf
Requires PyMuPDF (pip install pymupdf).
"""
import json
import sys

import pymupdf


def main(src, fields_json, dst):
    with open(fields_json, encoding="utf-8") as fh:
        records = json.load(fh)
    doc = pymupdf.open(src)
    counts = {}
    for r in records:
        page = doc[r["page"] - 1]
        kind = r["kind"]
        key = (r["page"], kind)
        counts[key] = counts.get(key, 0) + 1
        w = pymupdf.Widget()
        w.field_name = f"p{r['page']}_{kind}_{counts[key]:03d}"
        w.rect = pymupdf.Rect(r["x"], r["y"], r["x"] + r["w"], r["y"] + r["h"])
        w.border_width = 0
        w.fill_color = None
        if kind == "check":
            w.field_type = pymupdf.PDF_WIDGET_TYPE_CHECKBOX
            w.field_value = False
            w.text_color = (0, 0, 0)
        else:
            w.field_type = pymupdf.PDF_WIDGET_TYPE_TEXT
            w.text_font = "Helv"
            w.text_fontsize = 0 if r["h"] > 20 else 9
            w.text_color = (0, 0, 0)
            if r["h"] > 20:
                w.field_flags = pymupdf.PDF_TX_FIELD_IS_MULTILINE
        page.add_widget(w)
    doc.save(dst, garbage=3, deflate=True)
    print(f"Added {len(records)} fields to {dst}")


if __name__ == "__main__":
    if len(sys.argv) != 4:
        sys.exit(__doc__)
    main(*sys.argv[1:])
