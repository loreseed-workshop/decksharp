#import "../print/deck.typ": face, cards
#let lang = sys.inputs.at("lang",default:"en")
#let it = lang=="it"
#let tr(en,italiano) = if it {italiano} else {en}
#let green = rgb("#113f37")
#let red = rgb("#ac1b31")
#let pale = rgb("#edf3ee")
#let tag(t)=text(font:"DejaVu Sans Mono",weight:"bold",size:9pt,fill:red,t)
#let head(t)=block(above:3mm,below:1.6mm,text(size:14pt,weight:"bold",fill:green,t))
#let mini(i)=box(stroke:0.45pt+rgb("#b4bcb6"),fill:white,scale(35%,reflow:true,face(cards.at(i),i)))
#let prose(str) = {
  for (i,s) in str.split("*").enumerate() {
    if calc.odd(i) {strong(s)} else {s}
  }
}
#let column(lines)={
  for line in lines {
    if line.starts-with("#") {head(line.slice(1))}
    else {par(prose(line))}
  }
}
#let rules(data) = {
  let game=data.at(lang)
  set document(title:game.title,author:"Roberto Bisceglie")
  set page(paper:"a4",margin:(x:15mm,y:15mm),footer:context [
    #set text(size:8pt,fill:green)
    DECK\#  /  0.8.0   #h(4mm) *#game.title*   /   Playtest 0.1   #h(1fr) © Roberto Bisceglie   ·   #link("https://creativecommons.org/licenses/by/4.0/")[CC BY 4.0]   #h(5mm) #counter(page).display("1 / 1",both:true)
  ])
  set text(font:("Libertinus Serif","DejaVu Sans Mono"),size:if data.id in ("04","05") {12.3pt} else {11.6pt},lang:lang,fill:rgb("#151b19"))
  set par(leading:0.46em,spacing:0.7em)
  for (i,p) in game.pages.enumerate() {
    if i>0 {pagebreak()}
    tag("DECK#    /    "+data.id)
    h(1fr)
    tag(data.players+"   /   "+upper(data.profile)+"   /   "+"PLAYTEST")
    line(length:100%,stroke:1pt+green)
    text(size:if game.title.len()>22 {27pt} else {33pt},weight:"bold",fill:green,game.title)
    v(1mm)
    par(prose(p.intro))
    v(1mm)
    grid(columns:(1fr,1fr),gutter:8mm,column(p.left),column(p.right))
    v(3mm)
    block(width:100%,fill:pale,inset:4mm,radius:2mm)[
      #grid(columns:(auto,1fr),gutter:5mm,align(horizon)[#for k in p.cards {if data.id=="03" and k==3 {box(rotate(180deg,mini(k)))} else {mini(k)};if data.id!="03" {h(1mm)}}],[
        #tag(p.caption) \
        #prose(p.example)
      ])
    ]
    if i==0 and data.id in ("02","06"){
      let city=data.id=="02"
      let keys=if city {("", "3♦","Q♦","", "", "6♥","10♠","", "", "8♦","K♠","")} else {("R","P","R","·","·","·","·","8♦","·")}
      let caption=if city {tr("INITIAL GRID","GRIGLIA INIZIALE")} else {tr("THE STATION","LA STAZIONE")}
      v(2mm)
      grid(columns:(auto,1fr),gutter:6mm,
        grid(columns:if city {4} else {3},gutter:0.6mm,..keys.enumerate().map(pair=>{
          let (j,k)=pair
          let fg=if k=="" or k=="·" {green} else {white}
          let bg=if k=="" or k=="·" {pale} else if (city and j < 4) or k=="P" {red} else if city and j < 8 {rgb("#465665")} else {green}
          box(width:14mm,height:9.2mm,fill:bg,radius:0.6mm,align(center+horizon,text(weight:"bold",fill:fg,k)))
        })),
        align(horizon)[
          #tag(caption) \
          #if city {
            tr([View from the south. The empty wings let you build around a blocked line. Every card added to the middle row is a stop.],[Vista da sud. Le ali vuote permettono di aggirare un blocco. Ogni carta aggiunta alla riga centrale è una fermata.])
          } else {
            tr([R = recorder. P = patrol. Every card except the 8♦ starts face down. Follow the outer ring clockwise, starting towards the right.],[R = registratore. P = pattuglia. Solo l’8♦ parte scoperto. La pattuglia segue il perimetro in senso orario, inizialmente verso destra.])
          }
        ])
    }
    head(p.end)
    par(prose(p.close))
  }
}
