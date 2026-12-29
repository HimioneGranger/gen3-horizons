  highp float a=mix(f.y,f.x,rsSeaFog.z);
  vec3 seaColor=u_fogColor.rgb*mix(vec3(1.),vec3(.935,.944,.932),smoothstep(.65,.98,a));
  return vec4(mix(graded,seaColor,a),1.);
