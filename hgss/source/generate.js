// Build a separate circular voxel field for each connected landscape and depth.
// Each projected voxel occupies a 2x2 texel cell before the engine's normal projection.
const fs=require('fs'),{W,modes,randomInit,rnd,rgb,blend,tint,color,png}=require('./voxel')
const N=W/2,T=2*Math.PI,mod=x=>(x%N+N)%N,clamp=(x,a,b)=>Math.min(b,Math.max(a,x))
const palettes=Object.assign(modes,{grove:'123741 387439 b3dc53 f5978b',park:'163836 498633 c3e762 f695ac'})
const field=JSON.parse(fs.readFileSync(require('path').join(__dirname,'design.json')))
field.unshift({key:96,style:'park',layers:[{water:[]},{water:[]}],levels:[[44,65,64,84,98,114,135,113,100,81,54,68,54,32,32,51,31,49,69,68,69,64,90,85],[26,47,26,30,47,28,46,29,39,57,29,39,35,29,27,33,28,38,60,46,27,24,31,43]]},
{key:39,style:'grove',layers:[{water:[]},{water:[]}],levels:[[43,46,47,65,67,48,61,65,54,63,65,62,64,71,81,81,103,99,93,111,109,115,104,44],[32,42,30,44,42,34,41,43,29,47,40,44,44,43,50,30,46,50,29,47,30,41,50,45]]})
const ramp=(a,b,c)=>[a,blend(a,b,.38),blend(a,b,.72),b,blend(b,c,.28),blend(b,c,.59),c].map(v=>color(tint(v,1)))
function draw(g){
 const buf=new Uint32Array(W*384)
 randomInit(g.key)
 const alpine=/ice|snow|alpine/.test(g.style),snow=g.style=='snow',rock=alpine||/mortar|moon|shelf|violet|league|cape|lavender|tohjo/.test(g.style)
 const urban=/roof|garden|harbor/.test(g.style)
 const [sh,m,lit,accent]=palettes[g.style].split(' ').map(rgb)
 const pine=/ilex|viridian|ice|alpine/.test(g.style)
 const green=ramp(tint(sh,.77),m,lit),cool=ramp(tint(sh,.73),blend(m,rgb('105169'),.36),blend(lit,rgb('4caea3'),.45))
 const stone=alpine?ramp(...['243657','667e9c','e5f6ff'].map(rgb)):ramp(...['45374b','977764','edd397'].map(rgb))
 const ice=ramp(...['435f89','93b9dc','fffdf3'].map(rgb))
 const blossoms=ramp(sh,blend(m,accent,.64),blend(accent,rgb('fff1ae'),.57))
 for(let layer=0;layer<2;layer++){
  const bottom=layer?383:184,ceiling=layer?81:91
  const t=g.levels?g.levels[layer]:g.heights, water=g.layers[layer].water
  const wave=[3,7,11,16,29,53,83].map(f=>{let a=T*(f+Math.floor(rnd()*3))/N,p=rnd()*T;return x=>Math.sin(a*x+p)})
  const heights=[],open=[]
  for(let x=0;x<N;x++){
   let i=x*t.length/N,j=i|0,b=(1-Math.cos((i-j)*Math.PI))*.5
   let h=t[j]*(1-b)+t[(j+1)%t.length]*b
   if(layer&&!g.levels)h=h*.32+16
   let edge=180
   for(let [a,b] of water) edge=Math.min(edge,Math.abs((360*x/N-(a+b)/2+540)%360-180)-(b-a)/2)
   let s=clamp((edge-.35)/13,0,1);s=s*s*(3-2*s)
   h+=wave.reduce((a,f,i)=>a+f(x)*[8,6,5,3,2,1,1][i],0)*(g.levels?.4:layer?.65:1)
   if(snow&&!layer)h+=12*wave[1](x)+9*wave[2](x)
   heights.push(clamp(Math.round(s*h/2),0,ceiling-6));open.push(edge<=.35)
  }
  const put=(x,y,c)=>{x=mod(x);if(open[x]||y<0||y>=ceiling)return;let j=(bottom-2*y)*W+2*x;buf[j]=buf[j+1]=buf[j-W]=buf[j-W+1]=c}
  // Render stepped slopes back to front. Crest strata and tributary ridges share the same circular height field.
  const ridge=Array.from({length:N},(_,x)=>heights[x])
  for(let row=0;row<5;row++){
   for(let x=0;x<N;x++){
    let h=heights[x], hill=Math.max(0,Math.round(h*(1-.188*row)+Math.min(row*2,h*.1)*wave[2](x+row*26)))
    if(!h)continue
    if(snow&&row>0) hill=Math.max(0,Math.round(h*(1-row*.24)+Math.min(h*.35,10)*(wave[1](x+row*203)+.36*wave[3](x+row*171))))
    let c=snow||rock&&!layer&&h>31&&wave[1](x+43*row)>.03,p=c?stone:(row%2?cool:green)
    let side=heights[mod(x+5)]-heights[mod(x-5)]+3*wave[4](x+row*7)+3*wave[3](x)
    let ix=clamp(Math.round(2.45+side*.34+wave[5](x)*.55),0,5)
    let depth=1+Math.floor((wave[3](x+row*95)+1)*1.5)
    for(let y=0;y<hill;y++){
     let cap=hill-y<=depth
     let k=clamp(ix+(cap?2:0)+(row===0?0:-1),0,6)
     if(!c&&hill-y>2)k=clamp(2+Math.round(wave[2](x+row*45)+.7*wave[4](x+y)),1,4)
     if(snow){
      let u=x+Math.floor((hill-y)*.62)*(side>0?1:-1)
      let face=wave[3](u)+.55*wave[4](u+31*row)+.23*wave[5](u)
      let mask=hill-y<Math.max(1,Math.round((.2+face*.13)*hill+side*.38))
      let band=clamp(Math.round(2+1.45*face+.16*side),0,5)
      put(x,y,mask?ice[clamp(band+2,2,6)]:stone[band]);continue
     }
     if(c&&cap&&(snow||alpine&&h>=43))put(x,y,ice[clamp(ix+2,2,6)])
     else put(x,y,p[k])
    }
    ridge[x]=hill
   }
   // Low irregular blocks with top planes and offset, stepped shoulders.
   let origin=Math.floor(rnd()*N)
   for(let j=0;j<N;){
    let x=mod(origin+j),h=heights[x],y=ridge[x]
    let r=2+Math.floor(rnd()*5+(layer?1:0))
    j+=2+Math.floor(rnd()*5)
    if(h<4||snow||!layer&&rock&&h>29&&row<3&&wave[1](x+43*row)>.03)continue
    if(urban&&!layer&&row==0&&wave[2](x)>.25&&h>11){
     let w=2+Math.floor(5*rnd()),t=y+Math.floor(6*rnd())
     for(let a=-w;a<=w;a++)for(let b=y-9;b<=t;b++)put(x+a,b,b==t?stone[1]:a>1?stone[2]:b%3==0&&a%2===0?stone[1]:stone[4]);continue
    }
    if(row>2&&wave[1](x+row*8)>.54&&/park|grove|scrub|pasture|marsh/.test(g.style))continue
    let base=y-2-(row?Math.floor(rnd()*4):0)
    let card=wave[3](x+row*7)+wave[1](x)
    let conifer=pine&&rnd()<.57, p=card<-.3?cool:green, value=clamp(Math.floor(1+wave[1](x+row*19)+rnd()*1.8),0,3)
    if(conifer){
     // Use the same plant sites, crown heights and seed stream. The old
     // floor(q*.33) delayed the first branch until the fifth row.
     const tip=base+Math.floor(r*1.55)
     const variant=(x*13+row*11+r*3+layer*5)%17
     const tier=3+(variant%2)
     for(let q=0;q<=2*r;q++){
      const ledge=q>2 && q%tier===0
      const span=q===0?0:Math.min(r,1+Math.floor((q+(variant%3)-1)*.48))
      const w=ledge?Math.max(1,span-1):span
      const left=w+(q>2 && (variant+q)%5===0?1:0)
      const right=w+(q>2 && (variant+q)%7===2?1:0)
      for(let a=-left;a<=right;a++){
       const light=a<0?2:a===0?1:0
       const lip=q===0 || q===1 || (q>2 && q%tier===1)
       const shade=light+(lip?1:0)-(ledge?1:0)-(q>r?1:0)
       put(x+a,tip-q,p[clamp(value+shade,0,6)])
      }
     }
    }else{
     for(let k=0;k<4;k++){
      let dx=x+Math.floor((rnd()-.5)*r*1.72),dy=base+Math.floor((rnd()-.4)*r),w=2+Math.floor(.64*r*rnd()),t=dy+Math.max(2,Math.floor(w*.77))
      let v=clamp(value+(k==0?0:1)+(rnd()>.72?1:0),1,4)
      for(let a=-w;a<=w;a++){
       let roof=t-Math.floor(Math.abs(a)*.52)
       for(let b=dy-w;b<=roof;b++){
        let shade=b>=roof-Math.floor(w*.25)?2:a<0?0:-1
        if(b<dy-w*.42)shade--
        put(dx+a,b,p[clamp(v+shade,0,6)])
       }
      }
      if(k==3&&/park|grove|orchard/.test(g.style)&&rnd()<.075){
       put(dx,dy,blossoms[5]);put(dx-1,dy,blossoms[4]);put(dx,dy+1,blossoms[6])
      }
     }
    }
   }
  }
 }
 return buf
}
// Never overwrite the shipped atlases. Specify a fresh directory.
const path = require('path')
const target = process.argv[2]
if (!target || process.argv.length !== 3) throw Error('Usage: node generate.js NEW_DIRECTORY')
fs.mkdirSync(target)
for (const g of field) png(draw(g), path.join(target, 'region'+g.key+'.png'))
