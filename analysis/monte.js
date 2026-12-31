// DECK# 0.8.0. node analysis/monte.js [trials] [seed]. No dependencies.
'use strict';
const fs=require('fs'), assert=require('assert/strict');
const path=require('node:path');
const rows=fs.readFileSync(path.join(__dirname,'..','decksharp_matrix.csv'),'utf8').trim().split(/\r?\n/).slice(1,53).map(s=>s.split(','));
const N=+(process.argv[2]||100000), seed=+(process.argv[3]||20261230);
let state=seed;
function rand(){ // Mulberry32
 let t=state=(state+0x6D2B79F5)|0;t=Math.imul(t^t>>>15,t|1);t^=t+Math.imul(t^t>>>7,t|61);return ((t^t>>>14)>>>0)/4294967296;
}
const range=n=>Array.from({length:n},(_,i)=>i);
const cards=range(52),glyphs='•—+×△○□', suits='♥♦♣♠';
const mask=rows.map(r=>r[2].split('+').reduce((m,v)=>m|(1<<'NESW'.indexOf(v)),0));
const flip=m=>((m<<2)|(m>>2))&15;
const degree=rows.map(r=>r[2].split('+').length);
const prim=rows.map(r=>glyphs.indexOf(r[3])),mod=rows.map(r=>glyphs.indexOf(r[4])),suit=rows.map(r=>suits.indexOf(r[1]));
assert.equal(new Set(mask).size,15);
function shuffle(a){for(let i=a.length-1;i>0;i--){let j=Math.floor(rand()*(i+1));[a[i],a[j]]=[a[j],a[i]]}return a}
function cross(a,b,n,m){let x=range(n).map(()=>range(m).fill(0));for(let i of cards)x[a[i]][b[i]]++;return x}
const deg=degree.map(d=>d-1);
const result={N,seed,glyphs,suits,primary_degree:cross(prim,deg,7,4),modifier_degree:cross(mod,deg,7,4),suit_degree:cross(suit,deg,4,4),pairs:cross(prim,mod,7,7)};
const hist={};
function tally(key,v){let a=hist[key]??=Array(54).fill(0);a[v]++}
function summary(a){
 let mean=a.reduce((s,n,i)=>s+n*i,0)/N,sd=Math.sqrt(a.reduce((s,n,i)=>s+n*(i-mean)**2,0)/(N-1));
 function q(x){let s=0;return a.findIndex(n=>(s+=n)>=x*N)}
 assert.equal(a.reduce((s,n)=>s+n,0),N);
 return {mean,sd,se:sd/Math.sqrt(N),q10:q(.1),median:q(.5),q90:q(.9)};
}
// Fixed row-major grid. Score matched connections to north and west only.
// With choices, prefer earliest card in hand on ties and unrotated first.
const board=new Int32Array(16),parent=new Int32Array(16),size=new Int32Array(16);
function root(i){while(parent[i]!=i)i=parent[i];return i}
function grid(order,h,rotate,key){
 let hand=order.slice(0,h),links=0,big=1,parts=16;
 for(let i=0;i<16;i++){
  const up=i>=4&&(board[i-4]&4),left=i%4&&(board[i-1]&2);
  let best=-1,pick=0,m=0;
  for(let j=0;j<h;j++){
   let c=mask[hand[j]];
   for(let r=0;r<=rotate;r++,c=flip(c)){
    let score=Number(!!(up&&(c&1)))+Number(!!(left&&(c&8)));
    if(score>best){best=score;pick=j;m=c}
   }
  }
  board[i]=m;hand[pick]=order[i+h];parent[i]=i;size[i]=1;
  function join(j){links++;let b=root(j);if(b!==i){parent[b]=i;size[i]+=size[b];parts--}}
  if(up&&(m&1))join(i-4);
  if(left&&(m&8))join(i-1);
  big=Math.max(big,size[i]);
 }
 tally(key+'Links',links);tally(key+'Largest',big);tally(key+'Start',size[root(0)]);tally(key+'Parts',parts);
}
// Grow from one random tile. Any exposed exit into an empty cell is legal.
// Select a uniformly random compatible (frontier edge, card, orientation) triple.
// Other touching edges may be closed. H cards refilled without replacement.
const step=[-64,1,64,-1],occupied=new Uint8Array(4096);
function grow(order,h,rot,key,policy="all"){
 const hand=order.slice(1,1+h),cells=[2080],front=[];
 function place(x,m){
  occupied[x]=1;
  for(let j=front.length-1;j>=0;j--)if(front[j]>>2===x){front[j]=front[front.length-1];front.pop()}
  for(let d=0;d<4;d++)if((m>>d&1)&&!occupied[x+step[d]])front.push(4*(x+step[d])+((d+2)%4))
 }
 place(2080,mask[order[0]]);
 for(let k=1;k<16;k++){
  let count=0,pick,edge,m,best=-Infinity;
  for(let j=0;j<h;j++){
   let c=mask[hand[j]];
   for(let r=0;r<=rot;r++,c=flip(c)){
    if(r&&c===mask[hand[j]])continue;
    for(let f of front)if(c>>(f&3)&1){
     let value=0;
     if(policy==='fallback')value=-r;
     if(policy==='space'){
       let x=f>>2;
       for(let d=0;d<4;d++)if((c>>d&1)&&!occupied[x+step[d]])value++;
     }
     if(value<best)continue;
     if(value>best){best=value;count=0}
     count++;if(count===1||rand()<1/count){edge=f;pick=j;m=c}
    }
   }
  }
  if(!count)break;
  const x=edge>>2;assert(!occupied[x]&&(m>>(edge&3)&1));cells.push(x);place(x,m);hand[pick]=order[k+h]
 }
 tally(key,cells.length);for(let x of cells)occupied[x]=0;
}
// 12 plays from a hand of five, replacing every play. Distinguish hand
// from stock. The first 17 cards are always the same regardless of policy.
function economy(order,policy){
 const hand=order.slice(0,5);let events=0,opens=0;
 for(let k=0;k<12;k++){
  let idx=policy===0?Math.floor(rand()*5):0;
  for(let j=1;j<5;j++)if(policy*(degree[hand[j]]-degree[hand[idx]])>0)idx=j;
  let c=hand[idx];events+=+(prim[c]===5);opens+=degree[c];
  hand[idx]=order[5+k];
 }
 const held=hand.reduce((a,c)=>a+(prim[c]===5),0);
 const key=['low','random','high'][policy+1];
 tally(key+'Events',events);tally(key+'Held',held);tally(key+'Opens',opens);
 return 7-events-held
}
// Permutation test for the primary glyph vs degree table. Hold margins fixed.
const counts=new Int16Array(28);
function chi(a){
 counts.fill(0);for(let i=0;i<52;i++)counts[4*a[i]+deg[i]]++;
 let v=0;for(let i=0;i<28;i++){const e=(i<12?8:7)*(i%4===3?4:16)/52;v+=(counts[i]-e)**2/e}return v
}
const base=chi(prim),perm=prim.slice();let extreme=0;
let order=cards.slice();
for(let i=0;i<N;i++){
 shuffle(order);
 grid(order,1,0,'fixed');grid(order,1,1,'turn');grid(order,5,0,'hand');grid(order,5,1,'both');
 grow(order,1,0,'grow1');grow(order,1,1,'growTurn');grow(order,5,0,'grow5');grow(order,5,1,'growBoth');
 grow(order,5,1,'growFallback','fallback');
 grow(order,5,0,'growSpaceFixed','space');grow(order,5,1,'growSpaceTurn','space');
 grow(order,2,1,'growSpace2','space');grow(order,3,1,'growSpace3','space');grow(order,4,1,'growSpace4','space');
 const stock=economy(order,0);assert.equal(stock,economy(order,1));assert.equal(stock,economy(order,-1));
 tally('stock',stock);
 if(chi(shuffle(perm))>=base-1e-9)extreme++;
}
result.test={base,extreme,p:(1+extreme)/(N+1)};
const stats=result.stats={};
for(const [k,a] of Object.entries(hist)){
 let s=stats[k]=summary(a);
 if(k.startsWith('grow')||k.endsWith('Largest'))Object.assign(s,{p16:a[16]/N,p8:a.slice(8).reduce((a,b)=>a+b)/N});
 if(k.endsWith('Events'))Object.assign(s,{p0:a[0]/N,pPool:(7-s.mean)/40});
}
const exactLinks=12*(28*28-mask.filter(m=>(m&5)===5).length+28*28-mask.filter(m=>(m&10)===10).length)/(52*51);
const noEvent=range(12).reduce((p,i)=>p*(45-i)/(52-i),1);
result.exact={exactLinks,noEvent};
assert(Math.abs(stats.fixedLinks.mean-exactLinks)<6*stats.fixedLinks.se);
assert(Math.abs(stats.randomEvents.p0-noEvent)<6*Math.sqrt(noEvent*(1-noEvent)/N));
assert(Math.abs(stats.stock.mean-35*7/52)<6*stats.stock.se);
result.histograms=hist;
fs.writeFileSync(path.join(__dirname,'results.json'),JSON.stringify(result,null,2));
console.log(JSON.stringify(result.test));
for(let [k,s] of Object.entries(stats))console.log(k,...[s.mean,s.se,s.median,s.p16,s.p8,s.p0,s.pPool].map(v=>v==null?'-':v.toFixed(5)));
