// Coordinates are in millimetres. Each page has the same centred trim grid.
#set document(title: "DECK# · 0.8.0 · A4", author: "Roberto Bisceglie")
#set page(width: 210mm, height: 297mm, margin: 0mm)
#set text(font: "Libertinus Serif")
#let mode = sys.inputs.at("mode", default: "duplex")
#let cards = csv("../decksharp_matrix.csv").slice(1)
#assert(cards.len() == 54)
#let ink = rgb("#141416")
#let red = rgb("#bf162b")
#let grey = rgb("#757575")
#let at(x,y,c) = place(top + left, dx: x * 1mm, dy: y * 1mm, c)
#let label(x,y,s,c,v,flip:false,mono:false) = at(x - 15,y - 12,
  box(width:30mm,height:24mm,align(center+horizon,
    rotate(if flip {180deg} else {0deg},text(font: if mono {"DejaVu Sans Mono"} else {"Libertinus Serif"},
      weight:"bold",size:s * 1pt,fill:c,v)))))
#let seg(x,y,u,v,c,w) = at(x,y,line(end:((u - x)*1mm,(v - y)*1mm),stroke:w*1mm+c))
#let mark(x,y,g,c,flip:false) = {
  let d = if flip {-1} else {1}
  let l(a,b,f,h) = seg(x + a,y + b*d,x + f,y + h*d,c,0.82)
  if g == "•" {at(x - 1.25,y - 1.25,circle(radius:1.25mm,fill:c))}
  if g in ("—","+") {l(-3,0,3,0)}
  if g == "+" {l(0,-3,0,3)}
  if g == "×" {l(-2.3,-2.3,2.3,2.3); l(-2.3,2.3,2.3,-2.3)}
  if g == "○" {at(x - 2.65,y - 2.65,circle(radius:2.65mm,stroke:0.82mm+c))}
  if g == "□" {at(x - 2.5,y - 2.5,rect(width:5mm,height:5mm,stroke:0.82mm+c))}
  if g == "△" {
    at(x,y,polygon((0mm,-3mm*d),(3mm,2.5mm*d),(-3mm,2.5mm*d),stroke:0.82mm+c))
  }
}
#let face(row,i) = box(width:63mm,height:88mm,clip:true,{
  let (rank,suit,open,primary,modifier) = row
  let warm = suit in ("♥","♦") or i == 52
  let c = if warm {red} else {ink}
  let pen = if warm {ink} else {red}
  // The orientation dot sits outside the rotated index.
  at(57,82,circle(radius:0.9mm,fill:ink))
  if rank == "Jolly" {
    for flip in (false,true) {
      label(if flip {54} else {9},if flip {77} else {11},19,c,"★",flip:flip,mono:true)
      label(31.5,if flip {61} else {27},16,c,"J O K E R",flip:flip)
    }
    label(31.5,44,55,c,"★",mono:true)
  } else {
    if not open.contains("N") {seg(3,1.9,60,1.9,ink,1.75)}
    if not open.contains("S") {seg(3,86.1,60,86.1,ink,1.75)}
    if not open.contains("E") {seg(61.1,3,61.1,85,ink,1.75)}
    if not open.contains("W") {seg(1.9,3,1.9,85,ink,1.75)}
    for flip in (false,true) {
      let x = if flip {53.5} else {9.5}
      label(x,if flip {76} else {12},21,c,rank,flip:flip)
      label(x,if flip {68.5} else {19.5},17,c,suit,mono:true,flip:flip)
      mark(31.5,if flip {9} else {79},primary,pen,flip:flip)
      mark(if flip {9} else {54},if flip {79} else {9},modifier,pen,flip:flip)
    }
    if rank in ("J","Q","K") {
      for flip in (false,true) {
        label(31.5,if flip {57} else {31},45,c,rank,flip:flip)
      }
      label(31.5,44,22,c,suit,mono:true)
    } else if rank == "A" {label(31.5,44,52,c,suit,mono:true)}
    else {
      let n = int(rank)
      let pip(x,y) = label(x,y,23,c,suit,mono:true,flip:y > 44)
      if n <= 3 {
        pip(31.5,24); pip(31.5,64)
      } else {
        for x in (19.5,43.5) {
          pip(x,22); pip(x,66)
          if n in (6,7,8) {pip(x,44)}
          if n >= 9 {pip(x,36.7); pip(x,51.3)}
        }
      }
      if n in (3,5,9) {pip(31.5,44)}
      if n in (7,8,10) {pip(31.5,if n == 10 {29.3} else {33})}
      if n in (8,10) {pip(31.5,if n == 10 {58.7} else {55})}
    }
  }
})
#let back = box(width:63mm,height:88mm,{
  seg(31.5,0,31.5,88,ink,0.4)
  seg(0,44,63,44,ink,0.4)
})
#let sheet(n,reverse) = {
  for x in (10.5,73.5,136.5,199.5) {
    for y in (11,282) {seg(x,y,x,y + 4,grey,0.15)}
  }
  for y in (16.5,104.5,192.5,280.5) {
    for x in (5,201) {seg(x,y,x + 4,y,grey,0.15)}
  }
  at(15,7,text(size:8pt,fill:grey,weight:"bold","DECK#   /   0.8.0     +     " + if reverse {"VERSO   ·   BACK"} else {"RECTO   ·   FRONT     " + str(n + 1) + "/6"}))
  at(133,7,text(size:8pt,fill:grey,"A4    /    100%    /    63 × 88 mm    /    50 mm"))
  seg(145,12,195,12,grey,0.2)
  for x in (145,195) {seg(x,11,x,13,grey,0.2)}
  for i in range(9) {
    let k = 9*n + i
    at(10.5 + 63*calc.rem(i,3),16.5 + 88*calc.floor(i/3),if reverse {back} else {face(cards.at(k),k)})
  }
  at(15,286,text(size:8pt,fill:grey,"© Roberto Bisceglie     /     CC BY 4.0     /     creativecommons.org/licenses/by/4.0/"))
  at(154,286,text(size:8pt,fill:grey,"DECK#    ·    PRINT & PLAY"))
}
#for n in range(if mode == "back" {1} else {6}) {
  if n > 0 {pagebreak()}
  sheet(n,mode == "back")
  if mode == "duplex" {pagebreak(); sheet(n,true)}
}
