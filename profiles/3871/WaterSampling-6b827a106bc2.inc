 -- Preserve coastal depth and reflection weights. Grade only the water
 -- contribution at the sky return, shared by native tiles and the sea fan.
 local at='  return applyCaveDark(vec4(mix(graded,'
 local i=assert(source:find(at,1,true))
 source=source:sub(1,i-1)..[[
  if(frCoastalWater){
    // A border tile may be shore-colored even on the offshore fan.
    // Match the deep-water material only on the distant extension.
    if(u_coastalSea>.5){
      vec3 offshore=clamp((vec3(.165,.23,.395)*u_gradeMul+u_gradeAdd)*u_worldMul+u_worldAdd,0.,1.);
      float donor=smoothstep(-.12,.02,graded.r-graded.b);
      graded=mix(graded,offshore,donor*smoothstep(22.,36.,length(v_darkXZ-u_radialFog.xy)*u_radialFog.z));
    }
    // Return to the actual directional sky at distance. Preserve near water.
    highp float haze=clamp(frFogAmount,0.,1.);
    frFogAmount=haze/(.30+.70*haze);
  }
 ]]..source:sub(i)
