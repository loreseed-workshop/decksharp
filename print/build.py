"""Run from the repository root. No external Python dependencies."""
import argparse
import json
from zipfile import ZipFile, ZIP_DEFLATED
import csv
from collections import Counter
from pathlib import Path
import shutil
import subprocess

parser = argparse.ArgumentParser()
parser.add_argument("--sync", action="store_true", help="refresh Markdown snapshots")
parser.add_argument("--check", action="store_true", help="validate only")
parser.add_argument("--standalone", action="store_true", help="use standalone Typst")
args = parser.parse_args()

def require(condition, message):
    if not condition:
        raise SystemExit(message)

with open("decksharp_matrix.csv", encoding="utf-8-sig", newline="") as source:
    header, *cards = csv.reader(source)
ranks = "A 2 3 4 5 6 7 8 9 10 J Q K".split()
keys = [[rank, suit] for suit in "♥♦♣♠" for rank in ranks]
require([row[:2] for row in cards[:52]] == keys, "Expected A-K of hearts, diamonds, clubs and spades")
require(cards[52:] == [["Jolly", "—", "—", "—", "—"]]*2, "Check jokers")
edges, pairs = [], []
for rank, suit, exits, primary, modifier in cards[:52]:
    sides = exits.split("+")
    require(sides == [s for s in "NSEW" if s in sides] and 1 <= len(sides) <= 4, rank+suit)
    edges.append(exits)
    pairs.append((primary, modifier))
require(len(set(edges)) == 15 and len(set(pairs)) == 32, "Check configurations")
require(Counter(len(e.split("+")) for e in edges) == {1:16,2:16,3:16,4:4}, "Check connectivity")
require(all(sum(s in e for e in edges) == 28 for s in "NSEW"), "Check directions")
for column in zip(*pairs):
    require(Counter(column) == Counter("•—+×△○□"*7 + "•—+"), "Check glyphs")
for lang in ["en", "it"]:
    path = Path("docs") / lang / "decksharp_specs.md"
    content = path.read_text(encoding="utf-8")
    start = content.index("| A | ♥ |", content.index("## 13."))
    end = content.index("\n\n", start)
    table = "\n".join("| " + " | ".join(row) + " |" for row in cards)
    if lang == "en":
        table = table.replace("Jolly", "Joker")
    if args.sync:
        path.write_text(content[:start] + table + content[end:], encoding="utf-8")
    else:
        require(content[start:end] == table, f"{path} differs from CSV. Run python print/build.py --sync --check")
print("Checked 54 cards and both specification tables")
if not args.check:
    cmd = ["typst"] if args.standalone else ["quarto", "typst"]
    for mode, name in [("duplex","Decksharp-A4"),("faces","Decksharp-Faces"),("back","Decksharp-Back")]:
        subprocess.run(cmd + ["compile","--root",".","--ignore-system-fonts","--input","mode="+mode,
                              "print/deck.typ",name+".pdf"], check=True)
    games = json.loads(Path("games/catalog.json").read_text(encoding="utf-8"))
    for game in games:
        for lang in ("en", "it"):
            subprocess.run(cmd + ["compile","--root",".","--ignore-system-fonts","--input","lang="+lang,
                                  "games/"+game["slug"]+"/game.typ",game[lang]+".pdf"], check=True)
    for lang in ("en", "it"):
        with ZipFile("Decksharp-Games-"+lang.upper()+".zip", "w", ZIP_DEFLATED) as bundle:
            bundle.write("Decksharp-A4.pdf")
            for game in games:
                bundle.write(game[lang]+".pdf")
    # Keep inbound links to the old download working.
    shutil.copyfile("Decksharp-A4.pdf", "decksharp_nandeck.pdf")
