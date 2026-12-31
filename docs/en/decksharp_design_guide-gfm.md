# DECK# Game Design Guide
Roberto Bisceglie
2026-12-31

version: 0.8.0 · status: draft

## 1. Nature of this document

This guide does not prescribe how to build a game on DECK#. It shows
what the system offers — its mathematical properties, its productive
tensions, its spaces of possibility — so the designer can recognize and
deliberately exploit them.

DECK# is a substrate. The designer is the author. This document is an
orientation tool, not a constraint.

## 2. Reading the matrix

### 2.1 Frequencies and combinations

In each column •, — and + occur eight times each, the other four glyphs
seven times each. There are 32 distinct ordered pairs. The most
frequent, • with △, appears four times. Of the 49 possible pairs, 17
never appear. Check your trigger before assigning it a cost.

### 2.2 Open edges by suit

Each direction is open on 28 of the 52 ordinary cards. All 15 nonempty
patterns occur. The columns count cards with one to four open edges.

| Suit      |      1 |      2 |      3 |     4 |
|-----------|-------:|-------:|-------:|------:|
| ♥         |      4 |      7 |      2 |     0 |
| ♦         |      3 |      5 |      2 |     3 |
| ♣         |      3 |      3 |      7 |     0 |
| ♠         |      6 |      1 |      5 |     1 |
| **Total** | **16** | **16** | **16** | **4** |

### 2.3 Mean open edges per rank

| Rank       | Mean |
|------------|-----:|
| A          | 1.25 |
| 2, 5, 6, J | 1.50 |
| 4, 7       | 2.25 |
| 3, 9, 10   | 2.50 |
| Q          | 2.75 |
| 8, K       | 3.00 |

### 2.4 When a card leaves the deck

Suppose a primary ○ triggers an event. Six of its seven cards have at
least three openings. None are hearts. If you deliberately place 3♦ and
Q♦ on the map before shuffling, the chance of an event on the first draw
falls from 7/52 to 5/50. Both cards also have four exits. The map and
the event economy compete for the same cards.

Test a choice between spending 3♦ to resolve a challenge and placing it
to connect rooms. First play with fixed north, then allow half turns.
Record stranded cards and reachable rooms in both trials. On a
rectangular grid a quarter turn changes the footprint. Decide how to
handle that before allowing it.

Start with two cues per decision. Try hands of three, five, seven and
nine in both directions. Count how often players have to rearrange cards
or consult the key. Introduce another cue only if it changes a choice.

## 3. The three inherited axes

The standard deck carries three information axes that DECK# does not
redefine. How these axes are mapped to game concepts is the designer’s
first major decision — and probably the most structuring one.

### 3.1 Ordinal rank

Thirteen degrees from A to K. This axis is the richest in terms of
granularity.

Possible mappings:

- **Power or intensity**: higher = stronger. The most intuitive mapping,
  with connectivity texture as a spatial corollary.
- **Phase or stage**: A = beginning, K = end. Useful for narrative games
  or those with temporal arcs.
- **Discrete type**: A–6 = one type, 7–K = another. Reduces granularity
  in favor of simplicity.
- **Quantified resources**: rank as a pure number. Effective for
  economic games.

Face cards (J, Q, K) form a natural subclass. Treating them as a special
category adds a level of hierarchy at no component cost.

### 3.2 Color

Red / Black. Binary axis, maximally visible.

Possible mappings:

- **Faction or polarity**: the most immediate mapping. Two forces, two
  factions, two states.
- **Mode**: action/reaction, attack/defense, day/night.
- **Cost and benefit**: red = risk, black = safety — or vice versa.

Color is the axis with the highest visual salience. Assigning it a
mechanically low-importance meaning is a waste. Assigning it too much
importance makes it a game discriminator before the player can even read
the annotations.

### 3.3 Suit

Four suits, two red and two black. Suit carries an internal structure:
it is not merely a four-value axis, but a four-value axis with two
chromatic pairs.

Possible mappings:

- **Four independent categories**: classes, biomes, factions, resource
  types.
- **Two pairs with internal distinction**: hearts vs diamonds as
  variants of “red,” clubs vs spades as variants of “black.” Useful for
  systems with a two-level hierarchy.
- **Ignore suit, use only color**: legitimate if four categories create
  too much complexity for the target game.

### 3.4 Axis coherence

A key question to ask before playtesting: **do the inherited axes speak
to each other in a way that is coherent with the game’s tone?**

If rank maps to “threat level” and color maps to “ally/enemy,” the Red
King will be a maximum threat from an enemy. The Black Two will be a
minimal threat from an ally. Does this combination make sense in your
game? Does it produce interesting or confusing situations?

There is no single answer. There is only the necessity of having asked.

## 4. The graphic vocabulary

DECK#’s seven glyphs are aniconic: they depict nothing. This is a
feature, not a limitation. Aniconicity ensures that the semantics
assigned by the game do not conflict with pre-existing cultural
associations — or that it can do so deliberately.

### 4.1 Assigning semantics to glyphs

Some practical considerations:

**Exploit natural semantics without being bound by them.** The
specification suggests intuitive associations (△ = direction, × =
negation, ○ = cycle). These associations reduce the cognitive load for
new players. Using them is often the most efficient choice; ignoring
them is possible but requires a compensatory reference system (glossary,
legend).

**Primary and modifier are two distinct semantic layers.** Do not treat
them as two equivalent “properties.” An effective mapping tends to have
the primary as category or type (what this card is) and the modifier as
quality or state (how it behaves). The reversal is possible but rare.

**Consider total cognitive load.** Seven glyphs per layer, two layers,
plus three inherited axes: the player may need to decode up to five
dimensions per card. Reading simplicity must be field-tested, not
assumed.

### 4.2 Visual conflicts to avoid

The specification lists the shapes reserved for suits (heart, diamond,
trefoil, spade). The point is not merely aesthetic: a glyph that
resembles a suit creates reading ambiguity in real play conditions —
worn cards, non-ideal lighting, players unfamiliar with the system.

The square □ and circle ○ are the safest glyphs. The triangle △ is safe
in a corner position and when small. The line — and cross + are
automatically read as separators or connectors — an association to
exploit or counter with explicit instruction.

## 5. The spatial system

DECK#’s spatial system is optional at the profile level (Base vs
Extended), but its structure deserves attention even in pure card games
— because it defines how cards interact physically on the table.

### 5.1 Connectivity as a graph

When cards are placed adjacent on the table, edges marked as “wall”
close the passage; open edges create connection. The result is an
emergent topological graph: not the grid of a standard role-playing
game, not a fixed map, but a space that is built card by card during
play.

Design implications:

- The game can allow the player to choose card orientation (north pole =
  variable), creating a generative system. Each session produces a
  different map.
- The game can fix orientation, using connectivity as an intrinsic card
  property — a corridor is a corridor, regardless of how it is placed.
- The game can mix both approaches: free orientation during setup, fixed
  during play.

### 5.2 The hand → tile transition

When a card moves from hand to table, it changes ontology: from hidden
information to physical component. This transition must be specified by
the designer across three points:

**1. Reveal:** is the card placed face-down or face-up? A face-down card
is a space of uncertainty; a face-up one is shared information. Both
make sense in different contexts.

**2. Orientation:** is the north pole chosen by the player or fixed?
Choosing orientation is a strategic act if spatial annotations
(connectivity, triangle direction) carry mechanical weight.

**3. Activation:** do spatial annotations become active immediately or
at a later point? A card placed face-down with connectivity that
activates only on reveal creates a surprise mechanic. A card with a
delayed effect creates planning opportunities.

These three decisions are not independent. Defining them together
produces the tactical behavior of placement.

## 6. Jokers

Jokers are the two cards structurally outside the system: no inherited
axis, no DECK# annotation except the north pole dot on the front face.
On the back they receive quadrant markers — identical to all other cards
— so they are not recognizable when face-down. They are uninstantiated
variables.

The choice to use them — and how — says something fundamental about the
game’s architecture.

### 6.1 Mechanical wildcard

The Joker as universal card: it can be played as any card in the deck,
or as any rank/suit/glyph. Simple to implement, high strategic impact.
Risk: trivializing decisions if too powerful, or being ignored if too
weak.

### 6.2 Event card

The Joker as an interruption of normal flow: when drawn or played, it
triggers a global effect. It is not part of the “playable” deck in the
ordinary sense — it is a discontinuity marker. Useful for games with
narrative arcs or distinct game phases.

### 6.3 Global state tracker

The Joker as a fixed component on the table, not in hand. Used to track
a shared state — a counter, a phase, an active condition. In this case
it is never “played”: it is always visible, always present. Works in
games with persistent state variables between turns.

### 6.4 Category Joker

The two Jokers as two distinct entities (not interchangeable). Each
represents something irreducible to the ordinal system — a unique
character, a non-generatable resource, a singular event. Requires the
game to give them an explicit identity.

**The question to ask:** does your game need elements that cannot be
obtained by varying rank, suit, color, and glyphs? If so, Jokers are the
tool. If not, using them is optional — and omitting them is a design
choice, not an omission.

## 7. Design patterns

These are not templates. They are recurring configurations that emerge
from how the Base and Extended profiles are used in practice.
Recognizing them helps orient the ideation phase.

### 7.1 Pure card game

**Base Profile.** Cards stay in hand or are played as an action (not
placed as a grid). The spatial system is inactive or marginal. The core
of the game is hand management and resolution of played cards.

DECK# adds: two semantic levels per card (primary + modifier), plus the
three inherited axes. Games with drafting, combo, or emergent narrative
mechanics are possible without ever placing a card in tile mode.

Try scoring a pair instead of a single glyph. Check how often that pair
can occur.

### 7.2 Tactical grid and dungeon crawler

**Extended Profile.** Cards are placed on the table in tile mode,
building the play space. Edge connectivity defines the topology. Tokens
and dice manage entities and resolution.

DECK# adds: a generative space that changes each session, with
predetermined topological properties (connectivity) but variable
arrangement (orientation). The asymmetry of connectivity distribution
(see section 2.3) can naturally produce more open or more closed zones.

**Productive tension:** the hand → tile transition is the richest
mechanical moment. How space is revealed — who decides orientation, when
edges activate — defines the tactical rhythm of the game.

### 7.3 Solo and cooperative game

**Base or Extended Profile.** A single player (or cooperative group)
against the system. DECK# does not include oracle mechanics by default —
this is a deliberate choice. The designer must build an oracle engine
that uses the deck as a source of answers.

Possible approaches:

- Draw a card and read the primary glyph as an answer (yes/no/maybe,
  based on binary glyph oppositions).
- Combine rank + primary glyph to generate an event from a table.
- Use the connectivity of the drawn card to determine narrative
  direction.

DECK# provides sufficient multidimensional semantic space to build rich
oracle systems without requiring additional components.

### 7.4 Asymmetric multiplayer

**Base or Extended Profile.** Players with different roles, resources,
or capabilities. DECK# supports asymmetry through axis mapping: color
(red/black) is the most natural axis for differentiating factions. Suit
can add a second level of intra-faction differentiation.

Count the cards each faction can actually draw. Hearts have no primary ○
and diamonds hold three of the four fully open cards.

## 8. Emergent properties of the deck

Give a player the 3♦ and the A♠. Both can extend a passage that enters
from the north. The ace ends the passage. The three opens three more
ways out, but it also carries a ○. If that calls for a complication,
which card would you play?

The following experiments separate three decisions a designer can make.
Where may a card go? How much choice does the player have? When does a
symbol take effect? Each experiment used 100,000 shuffles of the 52
ordinary cards, drawing without replacement and refilling the hand after
each play. A passage requires both touching edges to be open.

### 8.1 Can you get there from here?

Fill a 4 × 4 grid from the top left, one row at a time. Choose the play
that joins the most neighbours already in place. The table gives mean
counts. Start includes the starting card and every card reachable from
it. Largest counts the biggest connected region anywhere on the map.

| Hand | Rotation | Links | Start | Largest |
|------|---------:|------:|------:|--------:|
| 1    |       0° |  6.95 |  2.31 |    4.79 |
| 1    |     180° |  8.46 |  3.24 |    5.68 |
| 5    |       0° | 11.01 |  5.71 |    8.33 |
| 5    |     180° | 10.99 |  5.33 |    8.17 |

With five cards and fixed north, fewer than one map in a hundred
connected all sixteen locations. That suits a game about rebuilding
roads. If every room must be accessible, change the placement rule.

### 8.2 Build outwards

Start with one random card. Pick an exposed exit, then place a matching
card in the empty space beyond it. Other touching sides may be closed.
Stop at sixteen cards or when no legal move remains. No discards. The
percentage is the share of trials reaching sixteen, including the first
card.

A random move picks among legal combinations of exit, card and
orientation. The alternative favours the new card with the most openings
towards empty spaces. Break ties at random.

| Hand |     Choice | Rotation | Reaches 16 |
|------|-----------:|---------:|-----------:|
| 1    |     Random |       0° |     12.20% |
| 1    |     Random |     180° |     31.36% |
| 5    |     Random |       0° |     73.80% |
| 5    |     Random |     180° |     69.70% |
| 5    |     Random | If stuck |     77.66% |
| 5    | Most exits |       0° |     90.70% |
| 5    | Most exits |     180° |     95.38% |

Allowing half turns changes which moves enter the draw. Random play can
therefore do worse with more options. A player can still ignore the
extra moves. Try allowing rotation only when no unrotated play works.

### 8.3 How many cards in hand?

Keep half turns and favour exits into empty spaces. How often does the
map reach eight cards? How often does it reach sixteen?

| Cards in hand | At least 8 | All 16 |
|---------------|-----------:|-------:|
| 2             |     76.24% | 62.00% |
| 3             |     89.22% | 79.37% |
| 4             |     95.48% | 89.66% |
| 5             |     98.28% | 95.38% |

Try three cards first. If play stalls before the first meaningful
decision, add a fourth. Record why the last move failed. An empty
frontier and a hand that matches no exit call for different remedies. A
redraw can help only in the second case.

### 8.4 Who controls the events?

Set the map aside. Play twelve cards from a hand of five. Each primary ○
triggers an event when played. Six of the seven circles have at least
three open sides. Compare choosing at random with always playing the
most or least open card.

| Play            | Mean events | No event |
|-----------------|------------:|---------:|
| Random          |        1.61 |   13.89% |
| Most openings   |        1.92 |    8.45% |
| Fewest openings |        0.86 |   37.60% |

After twelve plays and twelve refills, every strategy has seen the same
seventeen cards from a given shuffle. What changes is which five stay in
hand. Trigger events on play to let players defer them, or on draw to
take that choice away.

### 8.5 Reading the results

The figures describe these procedures. They do not predict how people
will play. The approximate 95% margin from sampling alone is at most
0.31 percentage points per proportion. A permutation test of primary
glyph against number of openings gave p = 0.130. This does not establish
independence. Count the combinations your game actually uses.

[Simulation code, methods and
results](https://github.com/loreseed-workshop/decksharp/tree/main/analysis)
· DECK# 0.8.0 · seed 20261230.

## 9. Designer checklist

Every game built on DECK# requires the designer to explicitly specify
the following elements. This checklist extends section 11 of the
specification with design-oriented questions.

### Inherited axes

- [ ] How is ordinal rank (A–K) mapped? Is it a continuous scale or
  discretized into tiers?
- [ ] How is color (red/black) used? Is the mapping mechanically
  significant?
- [ ] How are suits used? As four categories, two pairs, or is the suit
  distinction ignored?
- [ ] Are the three mappings mutually coherent? Do they produce
  interesting or problematic combinations?

### Graphic vocabulary

- [ ] What semantics are assigned to primary glyphs? Is it clearly
  documented for the player?
- [ ] What semantics are assigned to modifier glyphs? Is it distinct and
  complementary to the primary?
- [ ] Do the glyphs used exploit or contrast the natural semantics
  (section 4 of the specification)?

### Spatial system (if applicable)

- [ ] Is the profile Base or Extended?
- [ ] If Extended: how is the hand → tile transition managed (reveal,
  orientation, activation)?
- [ ] Is the connectivity distribution (1/2/3/4 open edges) congruent
  with the play space design?

### Jokers

- [ ] Are Jokers used? If so, how many (zero, one, both)?
- [ ] What role do they have: wildcard, event, state tracker, distinct
  entity?
- [ ] Is their role irreducible to that of any other card in the system?

### Playability

- [ ] How many information dimensions must the player decode to read a
  card? Is this load sustainable?
- [ ] Is balanced glyph distribution an asset for the game or does it
  create a problem to manage?
- [ ] If the game uses a deck subset (by suit, color, or rank), has
  glyph distribution in that subset been verified?
- [ ] Can play stall with no exits? What happens if only the hand is
  blocked?
- [ ] Do events trigger when drawn or when played?

------------------------------------------------------------------------

DECK#

© 2026 Roberto Bisceglie

Licensed under [Creative Commons Attribution 4.0 International (CC BY
4.0)](https://creativecommons.org/licenses/by/4.0/).
