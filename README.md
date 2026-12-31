# DECK#

An open playing-card annotation protocol by Roberto Bisceglie. Draft 0.8.0 · [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

## Printing

Print Decksharp-A4.pdf at actual size, A4, duplex, long edge. Test pages 1–2 first. Check the 50 mm line, registration and opacity. Cut the 3 × 3 grid using the outer marks. Each finished card is 63 × 88 mm. For manual assembly print Decksharp-Faces.pdf once and Decksharp-Back.pdf six times. Sleeve front and back together with opaque stock between them if necessary.

## Building the site

Run `quarto render` from the repository root with Python 3 available as python3. The pre-render hook checks the card data and builds the three vector PDFs using Quarto's bundled Typst and fonts. The old decksharp_nandeck.pdf URL serves a copy of the duplex file. For PDFs alone, use `python3 print/build.py --standalone` with Typst on PATH.

## Editing the matrix

Edit only decksharp_matrix.csv (UTF-8, five unquoted fields, one card per line). Run `python3 print/build.py --sync --check` and commit both Markdown snapshots with the CSV. The viewer and the print template read the CSV directly. Run `python3 print/build.py --check` for validation. Review the statistical examples in both design guides whenever assignments change.

The old generator and spreadsheet in legacy/ are historical records. They differ from this matrix and must not be used to manufacture compatible decks.

For rendered PDF checks install Pillow and pypdfium2 and run `python3 print/verify.py` after building. This checks every wall, orientation dot, glyph position and colour, and compares duplex pages with the separate files.

## Design experiments

Chapter 8 of the design guides uses the [Monte Carlo simulator and results](analysis/README.md). Run `node analysis/monte.js 100000 20261230` to reproduce the tables independently of the site build.
