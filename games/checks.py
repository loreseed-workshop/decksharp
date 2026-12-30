"""Lightweight playtest baselines. Run with Python 3 from the project root."""
import csv, random
from collections import Counter
from itertools import permutations
from statistics import mean

with open('decksharp_matrix.csv',encoding='utf-8-sig') as f:
    cards=list(csv.reader(f))[1:53]
rng=random.Random(20261230)
deck=list(range(52))
def fields(c):
    return cards[c][1],cards[c][3]

# Count truthful choices against a permit, including the modifier clause.
legal=[(a,b) for a,b in permutations(deck,2) if any(x==y for x,y in zip(fields(a),fields(b)))]
print('Contraband: truthful single cargo',len(legal), '/',52*51)
print('Thin Red Line: hits per 36 rolls (open, cover, bonus open, bonus cover)',
      [sum(i+j>=target for i in range(1,7) for j in range(1,7)) for target in [8,10,7,9]])

def tricks(n):
    deal=rng.sample(deck,n*12)
    hands=[deal[j::n] for j in range(n)]
    kept=[[] for _ in hands]
    leader=0
    trumps=0
    for _ in range(12):
        played=[]
        for k in range(n):
            h=hands[(leader+k)%n]
            follow=[c for c in h if played and cards[c][1]==suit]
            c=rng.choice(follow or h)
            h.remove(c)
            if not played:
                suit=cards[c][1]
                trump=cards[c][4]
            played.append(c)
        def value(c):
            return (2 if cards[c][3]==trump else int(cards[c][1]==suit), c%13)
        winner=max(range(n),key=lambda j:value(played[j]))
        trumps+=value(played[winner])[0]==2
        leader=(leader+winner)%n
        pool=kept[leader]
        pool.append(next((cards[c][3] for c in played if cards[c][3] not in pool),cards[played[0]][3]))
    assert sum(map(len,kept))==12 and not any(hands)
    return trumps,any(len(set(k))==7 for k in kept)
for n in [2,3,4]:
    outcomes=[tricks(n) for _ in range(10000)]
    print('Sevenfold',n,'mean trump wins / 12, P(any full set)',*[mean(c) for c in zip(*outcomes)])

# A deliberately simple route: each astronaut hugs their outer column.
# Each leg crosses three module boundaries, with intervening quadrant steps.
# Never scan, quiet or take a detour. Force only after a blocked crossing.
def flight():
    tiles=rng.sample([c for c in deck if c!=20],8)
    tiles[5]=20 # clockwise from the top left
    known={5}
    # From the lower quadrant closest to each wing: step out, one step up,
    # then cross. Return by reversing the path up to the airlock.
    paths=[[5,6,6,7,7,0,None,7,7,6,6,5],
           [5,4,4,3,3,2,None,3,3,4,4,5]]
    edges={(5,6):'WE',(5,4):'EW',(6,7):'NS',(7,0):'NS',(4,3):'NS',(3,2):'NS'}
    edges.update({(b,a):v[::-1] for (a,b),v in list(edges.items())})
    noise,used,patrol=1,0,1
    pos=[5,5]
    force=[False,False]
    def sound(k):
        nonlocal noise,used
        noise=max(1,noise+k)
        if noise==6:
            used+=1
            noise=3
    for path in paths:path.pop(0)
    while True:
        for i,path in enumerate(paths):
            for _ in range(2):
                if not path:break
                if path[0] is None:
                    path.pop(0)
                elif force[i]:
                    sound(1)
                    pos[i]=path.pop(0)
                    force[i]=False
                else:
                    for _ in range(3):
                        if not path or path[0] is None:break
                        a,b=pos[i],path[0]
                        if b not in known:
                            known.add(b)
                            _,_,_,p,m=cards[tiles[b]]
                            sound((p=='○')-(p=='+'))
                            if m=='×' and rng.randint(1,6)<=3:sound(1)
                        if a!=b:
                            x,y=edges[a,b]
                            if x not in cards[tiles[a]][2] or y not in cards[tiles[b]][2]:
                                force[i]=True
                                break
                        pos[i]=path.pop(0)
                if not any(paths):return used+1
        for _ in range(1+(noise>=4)):
            patrol=(patrol+1)%8
            used+=int(patrol!=5 and patrol in pos)
        used+=1
need=Counter(flight() for _ in range(10000))
print('Silent Running: minimum oxygen under fixed route',sorted(need.items()))
