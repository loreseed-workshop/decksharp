(() => {
  const root = document.querySelector('.ds');
  const it = root.lang === 'it';
  const cards = JSON.parse(document.querySelector('#ds-data').textContent);
  const select = document.querySelector('#choose-card');
  const suits = it ? ['Cuori','Quadri','Fiori','Picche'] : ['Hearts','Diamonds','Clubs','Spades'];
  const sides = it ? ['Nord','Est','Sud','Ovest'] : ['North','East','South','West'];
  const names = it ? ['punto','linea','croce','diagonale','triangolo','cerchio','quadrato']
                   : ['dot','line','cross','diagonal','triangle','circle','square'];
  const glyph = mark => names['•—+×△○□'.indexOf(mark)];
  cards.forEach(([rank,suit],i) => {
    const name = rank === 'Joker' ? (it ? 'Jolly ' : 'Joker ') + (i-51)
      : rank + ' ' + suit + ' · ' + suits['♥♦♣♠'.indexOf(suit)];
    select.add(new Option(name, i));
  });

  // Schematic faces keep the printed indices distinct from the protocol.
  function show(i) {
    select.selectedIndex = (i + cards.length) % cards.length;
    const [rank,suit,open,primary,modifier] = cards[select.selectedIndex];
    const joker = rank === 'Joker';
    const ink = '♥♦'.includes(suit) ? '#c31f32' : '#19191b';
    const pen = ink === '#19191b' ? '#c31f32' : '#19191b';
    const label = (x,y,size,value,color=ink) =>
      `<text x="${x}" y="${y}" fill="${color}" font-size="${size}" text-anchor="middle">${value}</text>`;
    const index = label(31,45,27,rank) + label(31,68,24,suit);
    const marks = label(184,49,30,modifier,pen) + label(110,282,32,primary,pen);
    const walls = ['M15 5H205','M215 15V293','M15 303H205','M5 15V293'];
    const edges = Array.from('NESW');
    const wall = walls.filter((_,k) => !open.includes(edges[k])).join(' ');
    const face = joker ? label(110,164,29,it ? 'JOLLY' : 'JOKER') :
      index + marks + `<g transform="rotate(180 110 154)">${index}${marks}</g>` +
      label(110,187,102,suit) + `<path d="${wall}" stroke="#111" stroke-width="10"/>`;
    document.querySelector('#ds-face').innerHTML =
      `<svg viewBox="0 0 220 308" xmlns="http://www.w3.org/2000/svg">
        <rect width="220" height="308" rx="14" fill="#fffdf7"/>
        ${face}<circle cx="203" cy="291" r="4" fill="black"/>
      </svg>`;
    const exits = sides.filter((_,k) => open.includes(edges[k])).join(' · ');
    document.querySelector('#ds-caption').textContent = joker
      ? (it ? 'Solo il punto di orientamento sul fronte. Sul dorso, gli stessi quadranti delle altre carte.'
            : 'Only the orientation dot on the face. The back has the same quadrants as every other card.')
      : (it ? 'Lati aperti' : 'Open edges') + ' — ' + exits + '\n' +
        (it ? 'Primario' : 'Primary') + ' — ' + glyph(primary) + '   /   ' +
        (it ? 'Modificatore' : 'Modifier') + ' — ' + glyph(modifier);
  }
  select.onchange = () => show(select.selectedIndex);
  document.querySelector('#prev-card').onclick = () => show(select.selectedIndex - 1);
  document.querySelector('#next-card').onclick = () => show(select.selectedIndex + 1);
  show(4);
  root.querySelector('.ds-controls').hidden = false;
})();
