 // Match the horizon plane's reflected sky as the local mirror retires.
 remoteSea=fill;
 if(openSea && water>.0){
  highp float r=length(delta.xz);
  float incidence=1.-clamp(abs(delta.y)/max(r,.01),0.,1.);
  skyReturn=min(1.,water*pow(incidence,5.)*smoothstep(15.,32.,r)/max(.001,1.-localMirror));
 }
