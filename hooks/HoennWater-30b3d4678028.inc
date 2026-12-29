uniform bool openSea;
float skyReturn=0.;
bool remoteSea=false;
// Match the reflected sea at the foot of the marine art without changing range fog.
vec4 seaContact(vec4 c){
 if(rangeFogEnabled && (remoteSea || skyReturn>0.)){
  float weight=smoothstep(.70,.98,rangeFogAmount())*(remoteSea?1.:skyReturn);
  c.rgb*=mix(vec3(1.),vec3(.935,.944,.932),weight);
 }
 return c;
}
vec4 waterLight(vec4 lit){
 lit.rgb=mix(lit.rgb,rangeFogColor*vec3(.72,.83,.97),skyReturn);
 return lit;
}
