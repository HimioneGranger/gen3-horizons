 if(coast==0. && (fill || labMap.w<-.5 || abs(waterY-pondParams.x)<.018)){
   float r=length(delta.xz);
   float incidence=1.-clamp(abs(delta.y)/max(.01,r),0.,1.);
   returnSky=min(1.,water*pow(incidence,5.)*smoothstep(15.,32.,r)/max(.001,1.-actualMirror));
 }
