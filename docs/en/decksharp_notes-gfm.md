# DECK# Design Notes
Roberto Bisceglie
2026-12-30

version: 0.8.0 · internal document

------------------------------------------------------------------------

## DC-01 — System name: DECK

**Decision:** the system is named DECK#. **Alternative considered:**
Deckpack. **Rationale:** DECK# reflects the nature of the system — a
shared vocabulary for communicating mechanical information. It is
language-agnostic while being a non-neutral name, which is appropriate:
the name is a meta-label, not a system component. Deckpack remains valid
for potential physical editions or commercial derivatives.

------------------------------------------------------------------------

## DC-02 — Base deck size: 52 + 2 Jokers

**Decision:** 54 cards total. **Rationale:** Jokers are structurally
distinct in the standard deck — the only cards without a suit or rank.
Excluding them would waste a design resource. Advertising cards present
in some decks are not standardized and are not part of the
specification.

------------------------------------------------------------------------

## DC-03 — Permanent marking

**Decision:** annotations with permanent marker. **Alternatives
considered:** erasable for all layers; mixed system. **Rationale:**
permanent marking transforms each deck into a unique artifact. Variable
states are tracked with physical tokens, which are already removable by
nature. The mixed system is available as an optional practice for
individual games but is not prescribed.

------------------------------------------------------------------------

## DC-04 — Open system: no rank → function mapping

**Decision:** DECK# does not assign mechanical functions by rank.
**Discarded alternative:** cardpack-spec v0.2.0 had defined Space (A–6)
/ Resource (7–10) / Actor (J–Q–K) as a fixed partition. **Rationale:**
that partition is the structure of a specific tactical game, not an open
vocabulary. It blocks any game that wants to use an Ace as a character
or a King as a territory. An open system does not prescribe what each
card represents — each game built on top does that.

------------------------------------------------------------------------

## DC-05 — Seven primary glyphs (closed vocabulary)

**Decision:** exactly 7 glyphs: dot, line, cross, diagonal, triangle,
circle, square. **Rationale:** they cover the primitive geometric shapes
producible with 1–4 strokes. Sufficiently visually distinct from each
other and from suits. The vocabulary is closed to guarantee
interoperability — a glyph not in the list does not exist in DECK#. The
asterisk from cardpack-spec v0.2.0 was excluded because visually
ambiguous and motivated by a semantic role (Joker) that the
specification must not pre-assign.

------------------------------------------------------------------------

## DC-06 — Glyph color: contrasting rule

**Original decision (v0.1–v0.6):** marker color is an independent
semantic layer, orthogonal to the glyph; convention not prescribed.
**Updated decision (v0.7):** glyph color follows a fixed contrasting
rule — black glyphs on red cards (♥/♦), red glyphs on black cards (♣/♠).
See DC-22. **Rationale for change:** a semantic axis that is “available
but not prescribed” never enters the canonical annotation. The
contrasting rule is simple, memorable, and guarantees high legibility on
all cards without requiring a color column in the matrix.

------------------------------------------------------------------------

## DC-07 — Back: exception for quadrant markers

**Original decision (v0.1–v0.5):** back excluded from annotation.
**Current decision (DC-11).** All 54 backs carry the same quadrant
marks. Moving the marks to the back keeps the primary glyph clear.

------------------------------------------------------------------------

## DC-08 — North pole convention

**Decision:** north pole = side with index in canonical position (NW at
top left). Dot in SE as orientation marker. **Problem:** cards have
vertical symmetry for ergonomic reasons. With spatial elements, this
must be explicitly broken. One dot suffices. If the printed index
occupies the corner, move the dot inward.

------------------------------------------------------------------------

## DC-09 — Symmetrical placement in hand mode

**Decision:** annotations in two mirror positions — primary glyph in S
zone with mirror in N; modifier in NE corner with mirror in SW. See
DC-18 for specific zones. **Source:** cardpack-spec v0.2.0 (zones
updated in DC-18). Rotation preserves the reading order. Visibility
depends on the spread of the hand.

------------------------------------------------------------------------

## DC-10 — Quadrant markers

**Decision:** present on the **back** of the 52 standard cards (migrated
from front face in v0.6, see DC-07 rev.). Two variants: minimal (four
short segments) or extended (`+` cross). Including both Jokers on the
same terms. **Source:** cardpack-spec v0.2.0 (universality established
in DC-17; migration to back in DC-07 rev. v0.6). **Rationale:** on the
front face, short segments were necessary to avoid covering pips. On the
back, the extended variant (full cross) becomes viable without
interference.

**Revision v0.7.1 (2026-05-13):** extended to Jokers on the back as
well. See DC-11 rev. for rationale.

------------------------------------------------------------------------

## DC-11 — Jokers as uninstantiated variables

**Decision:** Jokers carry only the SE dot on the face and the common
quadrant marks on the back. **Discarded alternative:** fixed asterisk in
cardpack-spec v0.2.0. **Rationale:** the asterisk assigns Jokers a
specific functional role before any game uses them. An open system
leaves Jokers as neutral surfaces. Their absence from the inherited axes
is already sufficient to distinguish them.

**Revision v0.7.1 (2026-05-13):** Jokers receive quadrant markers on the
back. The original rationale (Joker neutrality as a blank surface)
applies to the front face, not the back: quadrant markers are uniform on
all cards and convey no differential information. Their absence on Joker
backs made them recognizable when face-down, compromising fog of war.
The neutrality principle remains intact: the Joker is still free of
pre-assigned semantics on the front face.

------------------------------------------------------------------------

## DC-12 — Base and Extended profiles

**Decision:** two profiles with increasing requirements. **Source:**
cardpack-spec v0.2.0 (absent in DECK# v0.1). **Rationale:** the system
must be accessible with minimal materials but should not pretend all
games have the same requirements. The distinction is a scope
declaration, not a hierarchy.

------------------------------------------------------------------------

## DC-13 — “Designer responsibilities” section

**Decision:** explicit list of what every game built on DECK# must
specify. **Rationale:** without this section, a designer does not know
where their work begins. The list delimits the interface between
specification and game.

------------------------------------------------------------------------

## DC-14 — CC BY 4.0 License

**Decision:** Creative Commons Attribution 4.0 International.
**Alternatives considered:** CC0, CC BY-SA, proprietary license with
usage permission. **Rationale:** CC BY 4.0 balances openness and
attribution. It permits commercial use, does not impose copyleft on
derivatives, and requires only source citation. CC0 would have
sacrificed any ecosystem traceability. CC BY-SA would have created
friction for commercial games.

------------------------------------------------------------------------

## DC-15 — Single structural layer

**Decision:** glyphs are structural by definition. There is no separate
semantic layer added by the game — the designer interprets the
structural glyphs; they do not add their own layer. **Discarded
alternative:** two-layer model (DECK# structural + game semantic).
**Rationale:** the structural/semantic layer distinction is conceptual,
not physical. Only one annotation layer exists on the deck. Semantics is
a reading operation, not a writing one.

------------------------------------------------------------------------

## DC-16 — Three structural dimensions per card

**Decision:** each card is defined by three dimensions: Connectivity
(open edge patterns across 15 configurations), Primary (glyph in S
zone), Modifier (glyph in NE corner). Positional hierarchy, not
semantic: identical Primary + Modifier (e.g., ×/×) are legitimate
combinations. **Rationale:** three dimensions create a combinatorial
space (15 × 7 × 7 = 735 theoretical configurations) far richer than the
52 slots needed, guaranteeing design freedom in distribution.

------------------------------------------------------------------------

## DC-17 — Universal quadrant markers

**Decision:** quadrant markers are present on all 54 cards, including
both Jokers. **Discarded alternative:** variable presence as a matrix
dimension. **Rationale:** uniform spatial capability simplifies
annotation and shifts capacity management to the game, which can ignore
it, use it partially, or exploit it fully.

------------------------------------------------------------------------

## DC-18 — Zones: Primary in S, Modifier in NE

**Decision:** primary glyph in S zone (internal, lower middle edge) with
mirror in N; modifier in NE corner with mirror in SW. Center not
occupied by DECK# annotations. **Discarded alternative:** primary at
center (blocked by pips on number cards). Rotation preserves the reading
order. Visibility depends on the spread of the hand.

------------------------------------------------------------------------

## DC-19 — Annotation matrix as design artifact

The CSV fixes all 52 assignments. Frequencies are controlled across the
deck. Suit, rank, openings and glyphs can be correlated. See the design
guide, §2.

------------------------------------------------------------------------

## DC-20 — Pre-session annotation as absolute standard

**Decision:** the DECK# deck is fully annotated before any session. No
in-game annotation for the structural layer. **Rationale:** consistent
with the deck-as-fixed-artifact model. Removes a source of ambiguity
from the “Designer responsibilities” section — it is not a game choice,
it is a system constraint.

------------------------------------------------------------------------

## DC-22 — Glyph color: contrasting rule

**Decision:** black glyphs on red cards (♥/♦); red glyphs on black cards
(♣/♠). Fixed rule, no color column in the matrix. **Discarded
alternatives:** (1) color as independent semantic axis in the matrix —
requires designed distribution and adds complexity; (2) all glyphs in
black — loses legibility on black cards. **Rationale:** contrasting
color is entirely derivable from suit (zero new differential
information) but maximizes visual separation between annotation and
substrate. The rule’s simplicity is its primary value: anyone annotating
the deck can derive it without consulting the matrix.

------------------------------------------------------------------------

## DC-21 — Coexistence of quadrant marker and primary glyph in S zone

**SUPERSEDED in v0.6 by DC-07 rev.** Quadrant markers migrate to the
back: coexistence with the primary glyph in S zone is no longer an
issue. Section 5.1 of the spec (placement diagram) has been removed.

------------------------------------------------------------------------

## Open decisions

**DA-01 — CLOSED** (DC-16, DC-18): coexistence of multiple glyphs in the
same zone is not an issue — each zone holds at most one DECK# glyph.

**DA-02 — Deck subset notation:** standard system for documenting which
subset is used (e.g., `DECK#/♠A–6`).

**DA-03 — CLOSED:** compatibility with non-standard decks is out of
scope by definition. DECK#’s prerequisite is a standard French/poker
deck (52 + 2 Jokers). Spanish, German, and tarot decks do not satisfy
the inherited substrate of section 3.

**DA-04 — Superseded by DC-07 and DC-11.** Use identical back inserts if
the pattern obscures the marks.

------------------------------------------------------------------------

DECK#

© 2026 Roberto Bisceglie

Licensed under [Creative Commons Attribution 4.0 International (CC BY
4.0)](https://creativecommons.org/licenses/by/4.0/).
