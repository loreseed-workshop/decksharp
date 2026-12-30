// Node.js 24. Run from the repository root.
'use strict';
const fs=require('node:fs');
const N=+(process.argv[2]||10000);
let seed=20261230;
function random(){
 let t=seed=(seed+0x6D2B79F5)|0;
 t=Math.imul(t^t>>>15,t|1); t^=t+Math.imul(t^t>>>7,t|61);
 return ((t^t>>>14)>>>0)/4294967296;
}
const cards=fs.readFileSync('decksharp_matrix.csv','utf8').trim().split(/\r?\n/).slice(1,53).map(line=>{
 const [rank,suit,dirs,primary,mod]=line.split(',');
 return {rank,suit,primary,mod,red:'♥♦'.includes(suit),terminal:dirs.length===1,
         mask:dirs.split('+').reduce((m,d)=>m|(1<<'NESW'.indexOf(d)),0)};
});
const source=cards.find(c=>c.suit==='♦'&&c.rank==='8');
const pack=cards.filter(c=>c!==source);
const anchors=['2♥','A♦','6♣','A♠'];
const rest=pack.filter(c=>!anchors.includes(c.rank+c.suit));
const guaranteed=pack.filter(c=>anchors.includes(c.rank+c.suit));
require('node:assert')(guaranteed.length===4&&guaranteed.every(c=>c.terminal));
const step=[-4,1,4,-1];
const inBounds=(x,d)=>[x>3,x%4!==3,x<12,x%4!==0][d];
const outside=x=>x<4||x>=12||x%4===0||x%4===3;
const half=m=>((m<<2)|(m>>2))&15;
const power=c=>1<<'♥♦♣♠'.indexOf(c.suit);
function trial(limit,smart,deck){
 const board=Array(16).fill(0);board[5]=15;
 let hand=deck.slice(0,3),pos=3,served=0,n=1,recycle=0,overload=0;
 while(hand.length&&served!==15&&n<16){
  // A sealed network can never grow, even after a redraw.
  if(!board.some((m,x)=>step.some((delta,d)=>(m&(1<<d))&&inBounds(x,d)&&!board[x+delta])))break;
  let best=-Infinity,move=null;
  const need=c=>c.terminal&&!(served&power(c));
  for(let i=0;i<hand.length;i++){
   const c=hand[i],fault=c.primary==='○';
   if(fault&&hand.length<3)continue;
   for(let j=0;j<hand.length;j++){
    const wire=hand[j];
    if(i===j||!(c.red===wire.red||c.mod===wire.primary))continue;
    for(let x=0;x<16;x++){
     if(board[x])continue;
     for(const m of new Set([c.mask,half(c.mask)])){
      let ok=false,gain=0;
      for(let d=0;d<4;d++)if(inBounds(x,d)){
       const adj=board[x+step[d]];
       if(adj&(1<<((d+2)%4))){gain--;if(m&(1<<d))ok=true}
       if(!adj&&(m&(1<<d)))gain++;
      }
      if(!ok)continue;
      const goal=outside(x)&&need(c);
      let score=goal?100:0;
      if(smart)score+=gain*4-(need(wire)?20:0)-(need(c)&&!goal?20:0)-(fault?5:0);
      score+=random();
      if(score>best){best=score;move={x,m,i,j,goal,fault}}
     }
    }
   }
  }
  if(!move||(smart&&best< -7&&pos<limit)){
   if(pos>=limit)break;
   let drop=0,low=Infinity;
   for(let i=0;i<hand.length;i++){
    const v=random()+(smart&&need(hand[i])?1:0);
    if(v<low){low=v;drop=i}
   }
   hand.splice(drop,1);recycle++;
  }else{
   const {x,m,i,j,goal,fault}=move;
   if(goal)served|=power(hand[i]);
   board[x]=m;n++;
   if(fault)overload++;
   hand=hand.filter((_,k)=>!fault&&k!==i&&k!==j);
  }
  while(hand.length<3&&pos<limit)hand.push(deck[pos++]);
 }
 if(pos !== hand.length + 2*(n-1)+overload+recycle)throw Error('card conservation');
 return {score:served.toString(2).split('1').length-1,n,recycle,overload};
}
const configs=[24,30,36].flatMap(limit=>[false,true].map(smart=>({limit,smart,hist:[0,0,0,0,0],tiles:0,redraws:0,faults:0})));
function shuffle(a){
 for(let j=a.length-1;j>0;j--){const k=Math.floor(random()*(j+1));[a[j],a[k]]=[a[k],a[j]]}
 return a
}
for(let i=0;i<N;i++){
 shuffle(rest);
 for(let k=0;k<configs.length;k+=2){
  const limit=configs[k].limit;
  const deck=shuffle([...guaranteed,...rest.slice(0,limit-4)]);
  for(const s of configs.slice(k,k+2)){
   const r=trial(limit,s.smart,deck);
   s.hist[r.score]++;s.tiles+=r.n;s.redraws+=r.recycle;s.faults+=r.overload;
  }
 }
}
console.log(JSON.stringify({N,seed:20261230,configs}));
