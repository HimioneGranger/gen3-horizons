// HGSS voxel horizon rasterizer. Work in circular coordinates, including all
// land, brush clusters and lighting, so no join-specific operation is needed.
const fs=require('fs'),z=require('zlib');
const W=2172,H=384,pi=Math.PI,tau=2*pi,clamp=(v,l,h)=>Math.max(l,Math.min(h,v));
const rgb=s=>[0,2,4].map(k=>parseInt(s.slice(k,k+2),16));
function blend(c,b,f){return c.map((a,i)=>a*(1-f)+b[i]*f)}
const tint=(c,f)=>c.map(v=>clamp(Math.round(v*f),0,255));
const color=(c)=>((255<<24)|(c[2]<<16)|(c[1]<<8)|c[0])>>>0;
let seed;
function rnd(){seed=Math.imul(seed,1664525)+1013904223|0;return (seed>>>0)/4294967296}
function wave(n,phase){return x=>Math.sin(n*x*tau/W+phase)}
function png(buf,path){
 function word(i){let b=Buffer.alloc(4);b.writeUInt32BE(i>>>0);return b}
 function chunk(id,part){let b=Buffer.concat([Buffer.from(id),part]),crc=-1;for(let v of b){crc^=v;for(let k=0;k<8;k++)crc=(crc>>>1)^((crc&1)?0xedb88320:0)}return Buffer.concat([word(part.length),b,word(~crc)])}
 let raw=Buffer.alloc((W*4+1)*H);
 for(let y=0;y<H;y++)Buffer.from(buf.buffer,y*W*4,W*4).copy(raw,1+y*(W*4+1));
 fs.writeFileSync(path,Buffer.concat([Buffer.from('89504e470d0a1a0a','hex'),chunk('IHDR',Buffer.concat([word(W),word(H),Buffer.from([8,6,0,0,0])])),chunk('IDAT',z.deflateSync(raw,{level:7})),chunk('IEND',Buffer.alloc(0))]))
}
const modes={
 orchard:'204641 527443 d1d878 eaa796',ilex:'143538 306336 98c55a afbb74',violet:'244044 507543 bcd574 dca597',
 ruins:'384b46 687947 d8cb75 d6aa8b',autumn:'52383a 9c5531 f6b941 de4537',parkland:'1f4642 4c7836 c9da64 f4b2ae',
 pasture:'294b45 6c8745 dec962 edb978',tohjo:'204446 497748 c4d674 e8aaa1',shelf:'293e44 496c38 c9d371 d99367',
 mortar:'2c4042 607448 b9ca6a cf8d58',lake:'1c4043 4e754b c1c969 e88648',ice:'26394c 406164 9ab482 e5ba6d',
 alpine:'243c4c 436359 9fbb86 d8c784',league:'263749 4d6753 a6be77 d4955b',viridian:'12393c 236242 95c851 d79751',
 moon:'343845 657143 dbbe6c c99160',pallet:'254345 538253 c0db72 e9b69c',cape:'2a424e 467662 aac863 e09b84',
 estuary:'264751 5b8751 c5cd6c eca270',marsh:'214648 548340 b7c95c e5a877',lavender:'364359 637558 c7cf84 b98aaf',
 garden:'294049 57724c c7d57a e7a1a7',roof:'3b4b5c 637b57 c3ce72 dc9285',harbor:'2a4550 537758 c0c681 dda96a',
 scrub:'394c40 737f38 ddc066 c27d42',snow:'304860 607790 d5ecf6 badbe6'
}

module.exports={W,modes,randomInit(i){seed=(i*70132467)^0x3b147a},rnd,rgb,blend,tint,color,png}
