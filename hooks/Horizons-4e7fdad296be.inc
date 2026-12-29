 // The two western banks end above the distant sea on shallow rays.
 // Carry the last solid texel only to the sea footprint. Keep open columns clear.
 if(u_bankRow>0. && tc.y>u_bankRow && v_world.y<=1.85){
   highp float reach=length(v_world.xz-u_eye.xz)*u_m;
   highp float floorY=u_eye.y-max(0.,u_eye.y-.58)*reach/355.;
   if(v_world.y>=min(.75,floorY))tc.y=u_bankRow;
 }
