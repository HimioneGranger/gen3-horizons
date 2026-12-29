  vec3 seaMist=u_fogColor.rgb*mix(vec3(1.),vec3(.935,.944,.932),smoothstep(.70,.98,haze)*returnSky);
  return vec4(mix(mix(graded,u_fogColor.rgb*vec3(.72,.83,.97),returnSky),seaMist,haze),1.);
