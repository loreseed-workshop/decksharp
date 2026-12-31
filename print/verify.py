"""Optional print regression test. Run after building, with pypdfium2 and Pillow."""
import pypdfium2 as pdf, csv
from PIL import ImageChops
duplex,faces,back=[pdf.PdfDocument('Decksharp-'+s+'.pdf') for s in ('A4','Faces','Back')]
assert [len(x) for x in [duplex,faces,back]]==[12,6,1]
rows=list(csv.reader(open('decksharp_matrix.csv',encoding='utf8')))[1:]
def render(page):
    assert abs(page.get_width()*25.4/72-210)<0.01 and abs(page.get_height()*25.4/72-297)<0.01
    return page.render(scale=25.4/72*10).to_pil().convert('RGB')
b=render(back[0])
def same(a,b):
    assert ImageChops.difference(a,b).getbbox() is None
samples={}
for page in range(6):
    f=render(faces[page])
    same(f,render(duplex[2*page]))
    same(b,render(duplex[2*page+1]))
    for j in range(9):
        i=page*9+j
        rank,suit,openings,prim,mod=rows[i]
        x=105+j%3*630
        y=165+j//3*880
        tile=f.crop((x,y,x+630,y+880))
        def dark(a,b):return max(tile.getpixel((a,b)))<80
        assert dark(579,829)
        for side,pt in zip('NESW',[(315,19),(611,440),(315,861),(19,440)]):
            assert dark(*pt)==(i<52 and side not in openings),(rank,suit,side)
        if i<52:
            for a,h,g,rot in [(315,790,prim,0),(315,90,prim,1),(540,90,mod,0),(90,790,mod,1)]:
                patch=tile.crop((a-42,h-42,a+42,h+42))
                px=[v for v in patch.getdata() if v[1]<50]
                assert len(px)>200 and (max(v[0] for v in px)>100)==(suit in '♣♠'),(i,g)
                mask=patch.getchannel('G').point(lambda x:255 if x<128 else 0)
                if rot:mask=mask.rotate(180)
                if g not in samples:samples[g]=mask
                # Subpixel rasterisation varies by position. Align within 0.2 mm.
                def difference(dx,dy):
                    diff=ImageChops.difference(samples[g],ImageChops.offset(mask,dx,dy))
                    return diff.histogram()[255]
                assert min(difference(dx,dy) for dx in range(-2,3) for dy in range(-2,3)) < 275,(i,g)
assert len(samples)==7
print('54 orientation dots, 216 edge positions, 208 glyph masks, all page pairs OK')