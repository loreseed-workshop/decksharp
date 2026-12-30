#import "../../print/deck.typ": face, cards
#let it = sys.inputs.at("lang",default:"en") == "it"
#let tr(en,italiano) = if it {italiano} else {en}
#let title = tr("Night Shift","Turno di notte")
#let green = rgb("#113f37")
#let red = rgb("#ac1b31")
#let pale = rgb("#edf3ee")
#set document(title:title,author:"Roberto Bisceglie")
#set page(paper:"a4",margin:(x:15mm,y:15mm),footer:context [
  #set text(size:8pt,fill:green)
  DECK\#  /  0.8.0   #h(4mm) *#title*   /   Playtest 0.1   #h(1fr) © Roberto Bisceglie   ·   #link("https://creativecommons.org/licenses/by/4.0/")[CC BY 4.0]
])
#set text(font:("Libertinus Serif","DejaVu Sans Mono"),size:11pt,lang:if it {"it"} else {"en"},fill:rgb("#151b19"))
#set par(leading:0.49em,spacing:0.75em)
#let head(t)=block(above:3mm,below:1.6mm,text(size:15pt,weight:"bold",fill:green,t))
#let tag(t)=text(font:"DejaVu Sans Mono",weight:"bold",size:9pt,fill:red,t)
#let mini(i)=box(stroke:0.45pt+rgb("#b4bcb6"),fill:white,scale(35%,reflow:true,face(cards.at(i),i)))
#tag("DECK#    /    01") #h(1fr) #tag(tr("SOLO    /    BASE DECK","SOLITARIO    /    MAZZO BASE"))
#line(length:100%,stroke:1pt+green)
#text(size:34pt,weight:"bold",fill:green,title)
#v(1mm)
#tr([The hospital has its own generator. The school gym has twenty camp beds and a torch. Then the radio crackles. Three more shelters are calling. You have one crew left.],[L’ospedale ha un generatore. La palestra della scuola ha venti brande e una torcia. La radio gracchia. Chiamano altri tre rifugi. Ti è rimasta una sola squadra.])
#v(2mm)
#grid(columns:(1fr,1fr),gutter:8mm,[
#head(tr("01   Set up the city","01   Prepara la città"))
#tr([Remove both Jokers. Place the *8♦* face up in the second row, second column of an imaginary *4~×~4* grid. This is the substation. Leave room for one card above and to its left, two below and to its right.],[Togli i due Jolly. Metti l’*8♦* scoperto nella seconda riga, seconda colonna di una griglia immaginaria *4~×~4*. È la centrale. Lascia spazio per una carta sopra e una a sinistra, due sotto e due a destra.])

#tr([Set aside *2♥, A♦, 6♣, A♠*. Shuffle the remaining 47 cards. Take 26 unseen and shuffle the four shelters into them. This is your *30-card supply*. Put the rest away. Draw *three*.],[Separa *2♥, A♦, 6♣, A♠*. Mescola le altre 47 carte. Prendine 26 coperte e mescolaci i quattro rifugi. Hai una *riserva di 30 carte*. Metti via le altre. Pesca *tre carte*.])

#head(tr("02   Light the shelters","02   Illumina i rifugi"))
#tr([A card with *exactly one open side* is a shelter. It counts only on the outer ring of the grid, corners included. Power at least one shelter of *each suit* to win. A duplicate or interior shelter takes up space as usual.],[Una carta con *un solo lato aperto* è un rifugio. Conta solo sul perimetro della griglia, angoli inclusi. Vinci se alimenti almeno un rifugio *per ciascun seme*. I doppioni e i rifugi interni occupano comunque spazio.])

#head(tr("03   Take a turn","03   Gioca un turno"))
#tr([Choose one action. Then draw back up to three, or as many as remain. Keep playing with a smaller hand if necessary. Discards stay out of play.],[Scegli un’azione. Poi pesca fino ad avere tre carte o finché finisce la riserva. Puoi continuare con meno carte. Gli scarti restano fuori gioco.])

#tr([*Replace.* If the supply has cards, discard any one card and draw a replacement. You may do this even if you could build.],[*Cambia.* Se la riserva contiene carte, scarta una carta a scelta e sostituiscila. Puoi farlo anche se potresti costruire.])
],[
#head(tr("Build a line","Estendi la rete"))
#tr([*Build.* Choose one card from your hand as a site and a different card as its cable. The cable must meet at least one condition.],[*Costruisci.* Scegli dalla mano una carta come sito e un’altra come cavo. Il cavo deve soddisfare almeno una condizione.])

#tr([
- Its printed suit has the *same colour* as the site’s suit.
- Its *primary* glyph matches the site’s *modifier* by shape, regardless of ink.
],[
- Il suo seme ha lo *stesso colore* del seme del sito.
- Il suo glifo *primario* ha la stessa forma del *modificatore* del sito, anche se cambia l’inchiostro.
])

#tr([Read the primary at the middle of the bottom edge and the modifier at top right, with the orientation dot at bottom right.],[Con il punto in basso a destra, leggi il primario in basso al centro e il modificatore in alto a destra.])

#tr([*Overload.* If the site’s primary is ○ you must also discard the third card. You still need a valid cable. A ○ on the cable costs nothing extra.],[*Sovraccarico.* Se il primario del sito è ○ devi scartare anche la terza carta. Serve comunque un cavo valido. Un ○ sul cavo non comporta costi aggiuntivi.])

#tr([Place the site face up in an empty cell. You may turn it 180°. At least one edge must meet a card already in play with *both sides open*. A black wall on either side blocks that link. Other contacts may be blocked. Discard the cable and any overload cost. Placed cards stay put.],[Posa il sito scoperto in una casella libera. Puoi ruotarlo di 180°. Deve toccare almeno una carta in gioco lungo un lato *aperto da entrambe le parti*. Basta un muro nero per interrompere il collegamento. Gli altri contatti possono essere chiusi. Scarta il cavo e l’eventuale costo del sovraccarico. Le carte posate restano fisse.])
])
#v(2mm)
#block(width:100%,fill:pale,inset:4mm,radius:2mm)[
#grid(columns:(auto,1fr),gutter:5mm,align(horizon)[#mini(1) #mini(32) #mini(15)],[
#tag(tr("YOUR FIRST CALL","LA PRIMA CHIAMATA")) \
#tr([Place 2♥ above 8♦, opening down. Pay with 7♣. Its + matches the modifier on 2♥. Hearts is lit and you keep 3♦. Or place 3♦ to the right of 8♦. Use 2♥ as cable and lose 7♣ to the overload. Three new exits, no shelter yet.],[Posa il 2♥ sopra l’8♦, apertura in basso. Paga col 7♣. Il suo + coincide col modificatore del 2♥. Il rifugio di cuori ha corrente e conservi il 3♦. Oppure posa il 3♦ a destra dell’8♦. Usa il 2♥ come cavo e perdi il 7♣ per il sovraccarico. Tre nuove uscite, ancora nessun rifugio.])
])
]
#let plan(site) = grid(columns:4,rows:4,gutter:0.6mm,..range(16).map(i=>{
  let hub=i==5
  let active=site==i
  let bg=if hub {green} else if active {red} else {pale}
  box(width:11mm,height:8mm,fill:bg,radius:0.6mm,align(center+horizon,
    text(fill:white,size:10pt,weight:"bold",if hub {"8♦"} else if active {if site==1 {"2♥"} else {"3♦"}} else {""})))
}))
#v(2mm)
#grid(columns:(1fr,1fr),gutter:8mm,
  grid(columns:(auto,1fr),gutter:3mm,plan(1),align(horizon)[
    #tag(tr("SHELTER","RIFUGIO")) \
    #tr([Discard 7♣. Keep 3♦. Draw two.],[Scarta il 7♣. Tieni il 3♦. Pesca due carte.])
  ]),
  grid(columns:(auto,1fr),gutter:3mm,plan(6),align(horizon)[
    #tag(tr("JUNCTION","INCROCIO")) \
    #tr([Discard 2♥ and 7♣. Draw three.],[Scarta il 2♥ e il 7♣. Pesca tre carte.])
  ]))
#head(tr("04   End of shift","04   Fine turno"))
#tr([Stop as soon as all four suits are lit, no open exit leads to an empty cell inside the grid, or neither action is possible. Count distinct suits lit, from 0 to 4. Only four wins. For a shorter or longer supply, shuffle the four shelters into 20 or 32 cards instead of 26.],[Vinci appena alimenti un rifugio sul perimetro per ciascuno dei quattro semi. Se nessuna uscita dà su una casella libera nella griglia o non puoi più agire, fermati e conta i semi serviti sul perimetro. Per variare la riserva mescola i quattro rifugi con 20 o 32 carte invece di 26.])
