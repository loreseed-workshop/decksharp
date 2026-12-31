# Night Shift / Turno di notte

Solo, DECK# 0.8.0, Base, playtest 0.1. © Roberto Bisceglie, CC BY 4.0.

Run `python print/build.py --standalone` from the repository root with Typst installed. The site pre-render also builds both languages. The rules import the same card drawing function and CSV as the full deck.

## Setup and simulation

Four one-exit cards (2♥, A♦, 6♣, A♠) are shuffled into the supply. With 30 cards drawn blindly from 51, inclusion-exclusion gives a 14.95% chance that at least one suit has no shelter (counts 4, 3, 3, 6). Seeding the supply removes this specific failure. A deal may still be unwinnable.

Run `node games/night-shift/sim.js 10000` with Node.js 24. Seed 20261230. Paired shuffles within each supply size. Both policies prioritise new scoring shelters. The first breaks ties randomly and replaces only when stuck. The second rewards net openings, penalises spending unserved shelters and overloading, and sometimes replaces a card instead of building. Neither looks ahead. Histograms run from zero to four suits. Results are model outputs, not human win rates.

| Supply including four shelters | First policy | Second policy |
|---|---:|---:|
| 24 | 22.99% | 63.80% |
| 30 | 22.60% | 68.63% |
| 36 | 20.23% | 69.87% |

For playtests record elapsed time, suits reached, whether the grid sealed, and one decision where matching the modifier changed the cable choice. Check whether people distinguish a primary circle from a modifier and notice when a terminal lies inside the perimeter.
