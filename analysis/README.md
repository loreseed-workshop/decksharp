# DECK# 0.8.0 · Monte Carlo

From the repository root run `node analysis/monte.js 100000 20261230` with Node.js 24. No packages required. The script reads the canonical CSV and replaces [results.json](results.json). The published numbers use the default seed and trial count. The simulation runs independently of the website build.

See chapter 8 of the [English](../docs/en/decksharp_design_guide.md) or [Italian](../docs/it/decksharp_guida_design.md) design guide. The 17 scenarios use the same shuffled deck per trial. Each trial also permutes primary glyphs for the global association test. All games exclude Jokers. The policies are examples for playtesting.

## Outputs

- `stats` contains means, sample standard deviations, standard errors of means and quantiles. `histograms` stores counts indexed by outcome. `p8` and `p16` give the probability of reaching at least eight or all sixteen cards.
- Grid runs score existing north and west connections, breaking ties by hand position then by preferring 0°. `fixed`, `turn`, `hand` and `both` correspond to the rows in §8.1. `Start` counts all tiles reachable from the first, `Largest` the largest component, `Parts` all components, `Links` all passages.
- Growth samples legal triples of exit, card and distinct opening orientation. A placement connecting multiple exits can occur through each exit. Other contacts may be blocked. `growFallback` allows 180° only when stuck. `growSpace` prioritizes openings on the new tile facing empty cells. Means are capped at 16.
- Economy uses five hand slots. High and low break ties by first slot. `Events` counts played circles, `Held` circles left in hand, `Opens` total openings played and `stock` circles unseen. `p0` is the frequency of no events. `pPool` assumes the remaining hand is shuffled back into the stock.
- `test` uses Pearson's chi-square with fixed margins and a plus-one correction. Matrix order follows `glyphs` and `suits`, with degree columns 1 to 4. `exact` records combinatorial checks. Changing the matrix requires reviewing the tests, both guides and the published snapshot.

## Riprodurre le prove

Fonte [decksharp_matrix.csv](https://github.com/loreseed-workshop/decksharp/blob/4351f2cde59716bc0f09d91572c6100d8bb5e43a/decksharp_matrix.csv), Roberto Bisceglie, CC BY 4.0. La matrice di riferimento è quella nella radice del repository.

Con Node.js 24 esegui `node analysis/monte.js 100000 20261230` dalla radice del repository. Rigenera analysis/results.json. Ogni replica usa la stessa permutazione per le diverse strategie. Jolly esclusi. La pesca avviene senza reinserimento. Le regole seguenti sono ipotesi sperimentali.

## Chiavi dei risultati

- stats riporta media, deviazione standard, errore standard della media, quantili e frequenze. histograms contiene conteggi per valore, a partire da zero. p16 e p8 misurano il raggiungimento di 16 e di almeno 8 carte.
- Griglia 4 × 4 riempita per righe, dall’alto a sinistra. Un passaggio esiste solo con entrambi i lati aperti. Si massimizzano i collegamenti già realizzabili verso nord e ovest. Parità risolta per posizione nella mano, poi preferendo 0°. fixed usa la prima carta senza ruotare, turn consente 180°, hand sceglie fra cinque senza ruotare, both combina le due facoltà. Links conta i collegamenti, Start la zona iniziale, Largest la maggiore, Parts le componenti isolate fra loro.
- grow parte da una carta casuale fissa, più una mano che si reintegra dopo ogni mossa. Su una griglia senza limiti si sceglie un'uscita verso una casella vuota e si colloca una carta con apertura corrispondente. Gli altri contatti possono rimanere chiusi. Stop a 16 carte o quando nessuna mossa è possibile. Nessuno scarto. Le medie si fermano a 16.
- grow1 e growTurn hanno una sola opzione di carta. grow5 e growBoth ne hanno cinque. Turn e Both ammettono rotazioni di 180°. La scelta è uniforme sulle terne valide di uscita, carta e orientamento distinto. Una mossa che crea più collegamenti può essere raggiunta da più uscite. Fallback usa 180° solo se necessario. Space sceglie la nuova carta che offre più aperture verso caselle libere, a parità sorteggia. SpaceFixed e SpaceTurn usano cinque carte. Space2, Space3 e Space4 ammettono 180° con mani più piccole.
- Economia separata dal piazzamento. Mano di cinque, dodici giocate con reintegro, evento al ○ primario. random sorteggia, high privilegia più aperture e low meno aperture. A parità prevale il primo posto della mano. Events conta gli eventi giocati, Held quelli in mano, Opens la somma delle aperture, stock gli eventi nelle 35 carte non viste. p0 è la frequenza senza eventi, pPool la probabilità dopo aver rimescolato la mano nel residuo.
- test confronta il chi quadrato primario × numero di aperture con permutazioni dei primari a margini fissi. Le tabelle seguono glyphs e suits. Le colonne degree vanno da 1 a 4. exact fornisce controlli combinatori per la griglia e per gli eventi.

Il margine Monte Carlo puntuale al 95% sulle frequenze è al massimo circa 0,31 punti percentuali con 100.000 prove. Non misura l’incertezza sul comportamento dei giocatori.
