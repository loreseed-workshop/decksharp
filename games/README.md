# DECK# games · playtest 0.1

Each A4 sheet uses the same card renderer as the print deck. Run `python print/build.py --standalone` from the repository root with Typst installed, or use the Quarto site build. The two ZIP files contain one duplex deck and six games each. The order and output names are in catalog.json. Each rules.json holds Italian and English pages. Example numbers are zero-based CSV positions. Night Shift has its own existing layout and simulation.

## Mechanical checks

Run `python games/checks.py` from the root (Python 3.10, standard library, seed 20261230). This tests selected procedures and simple policies. No human playtest is implied.

- Thin Red Line. A shot hits on 15/36 rolls in the open or 6/36 in cover. Matching the firing modifier changes those to 21/36 and 10/36. Check actual depot congestion and the last activation advantage at the table.
- The Things We Left Behind. Any incomplete connected footprint has at least one adjacent empty cell on the 3 × 3 board. Walls affect stories only. At most 17 draws are needed, counting the last refill. Test whether a second voice can complicate a memory without overriding the first.
- Contraband. A uniformly sampled cargo can truthfully match its permit in 900 of 2,652 ordered pairs. At four players 24 cargoes and 24 permits fit in the 52-card deck. Observing bluff frequency requires actual opponents.
- Sevenfold. In 10,000 random legal deals per table size, keeping a new sign when possible, trumps won 2.63, 4.13 and 5.42 tricks of twelve on average for 2, 3 and 4 players respectively. A complete collection occurred for at least one player in 24.35%, 11.26% and 4.58% of deals. This is a baseline for testing the collection bonus.
- Silent Running. For 10,000 trials each astronaut takes their own outer column, returning by the same path. Left astronaut first. Move as far as possible, force after a block, retrieve at once. No scans, quiet actions or detours. The route succeeds with nine oxygen in 6,208 trials and with twelve in 9,923. These results motivated nine as the standard supply. The patrol checks entries including intermediate stops. Matching the starting oxygen to the total spent is a loss before returning.
- Night Shift. See [the dedicated simulation notes](night-shift/README.md).

The design notes for players are on the Games and Giochi pages. Keep the two languages and any rule-dependent tests in sync.
