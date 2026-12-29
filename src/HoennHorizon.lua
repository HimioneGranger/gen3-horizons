local V=...
local maps={["RU_ROUTE111"]={"corridor",0,0,40,140,"Route111","Route111"},["RU_MAUVILLE_CITY"]={"corridor",0,140,40,20,"Route111","MauvilleCity"},["RU_ROUTE113"]={"corridor",-100,0,100,20,"Route111","Route113"},["RU_ROUTE112"]={"corridor",-40,20,40,60,"Route111","Route112"},["RU_ROUTE110"]={"corridor",0,160,40,100,"Route111","Route110"},["RU_ROUTE117"]={"corridor",-60,140,60,20,"Route111","Route117"},["RU_ROUTE118"]={"corridor",40,140,80,20,"Route111","Route118"},["RU_FALLARBOR_TOWN"]={"corridor",-120,0,20,20,"Route111","FallarborTown"},["RU_LAVARIDGE_TOWN"]={"corridor",-60,60,20,20,"Route111","LavaridgeTown"},["RU_SLATEPORT_CITY"]={"coast",0,260,40,60,"Route111","SlateportCity"},["RU_ROUTE103"]={"lowland",-80,220,80,20,"Route111","Route103"},["RU_VERDANTURF_TOWN"]={"corridor",-80,140,20,20,"Route111","VerdanturfTown"},["RU_ROUTE119"]={"rainforest",80,0,40,140,"Route111","Route119"},["RU_ROUTE123"]={"uplands",120,140,140,20,"Route111","Route123"},["RU_ROUTE114"]={"uplands",-160,0,40,80,"Route111","Route114"},["RU_ROUTE109"]={"coast",0,320,40,60,"Route111","Route109"},["RU_ROUTE134"]={"ocean",40,260,80,40,"Route111","Route134"},["RU_OLDALE_TOWN"]={"lowland",-80,240,20,20,"Route111","OldaleTown"},["RU_ROUTE116"]={"lowland",-160,120,100,20,"Route111","Route116"},["RU_FORTREE_CITY"]={"rainforest",120,0,40,20,"Route111","FortreeCity"},["RU_ROUTE122"]={"ocean",220,100,40,40,"Route111","Route122"},["RU_ROUTE115"]={"coast",-200,40,40,80,"Route111","Route115"},["RU_ROUTE108"]={"coast",-60,360,60,20,"Route111","Route108"},["RU_ROUTE133"]={"ocean",120,260,80,40,"Route111","Route133"},["RU_ROUTE101"]={"lowland",-80,260,20,20,"Route111","Route101"},["RU_ROUTE102"]={"lowland",-130,240,50,20,"Route111","Route102"},["RU_RUSTBORO_CITY"]={"lowland",-200,120,40,60,"Route111","RustboroCity"},["RU_ROUTE120"]={"rainforest",160,0,40,100,"Route111","Route120"},["RU_ROUTE121"]={"rainforest",200,80,80,20,"Route111","Route121"},["RU_ROUTE107"]={"coast",-120,360,60,20,"Route111","Route107"},["RU_ROUTE132"]={"stilt-town",200,260,80,40,"Route111","Route132"},["RU_LITTLEROOT_TOWN"]={"lowland",-80,280,20,20,"Route111","LittlerootTown"},["RU_PETALBURG_CITY"]={"lowland",-160,230,30,30,"Route111","PetalburgCity"},["RU_ROUTE104"]={"lowland",-200,180,40,80,"Route111","Route104"},["RU_LILYCOVE_CITY"]={"port",280,70,80,40,"Route111","LilycoveCity"},["RU_DEWFORD_TOWN"]={"coast",-140,360,20,20,"Route111","DewfordTown"},["RU_PACIFIDLOG_TOWN"]={"stilt-town",280,260,20,40,"Route111","PacifidlogTown"},["RU_ROUTE105"]={"coast",-200,260,40,80,"Route111","Route105"},["RU_ROUTE124"]={"ocean",360,60,80,80,"Route111","Route124"},["RU_ROUTE106"]={"coast",-200,340,80,20,"Route111","Route106"},["RU_ROUTE131"]={"stilt-town",300,260,60,40,"Route111","Route131"},["RU_ROUTE126"]={"ocean",360,140,80,80,"Route111","Route126"},["RU_ROUTE125"]={"ocean",440,60,80,40,"Route111","Route125"},["RU_MOSSDEEP_CITY"]={"ocean",440,100,80,40,"Route111","MossdeepCity"},["RU_ROUTE130"]={"ocean",360,260,80,40,"Route111","Route130"},["RU_ROUTE127"]={"ocean",440,140,80,80,"Route111","Route127"},["RU_ROUTE129"]={"ocean",440,260,80,40,"Route111","Route129"},["RU_ROUTE128"]={"ocean",440,220,120,40,"Route111","Route128"},["RU_EVER_GRANDE_CITY"]={"ocean",560,180,40,80,"Route111","EverGrandeCity"},["RU_ABANDONED_SHIP_DECK"]={"ocean",-11.5,-10.5,23,21,"AbandonedShip_Deck","AbandonedShip_Deck"},["RU_BATTLE_TOWER_OUTSIDE"]={"ocean",-14.5,-15.0,29,30,"BattleTower_Outside","BattleTower_Outside"},["RU_JAGGED_PASS"]={"volcanic",-15.0,-23.0,30,46,"JaggedPass","JaggedPass"},["RU_MT_CHIMNEY"]={"volcanic",-20.0,-23.5,40,47,"MtChimney","MtChimney"},["RU_MT_PYRE_EXTERIOR"]={"mountain-island",-19.0,-25.5,38,51,"MtPyre_Exterior","MtPyre_Exterior"},["RU_MT_PYRE_SUMMIT"]={"mountain-island",-25.0,-18.5,50,37,"MtPyre_Summit","MtPyre_Summit"},["RU_PETALBURG_WOODS"]={"dense-woods",-24.0,-22.0,48,44,"PetalburgWoods","PetalburgWoods"},["RU_SAFARI_ZONE_NORTHEAST"]={"rainforest",-20.0,-20.0,40,40,"SafariZone_Northeast","SafariZone_Northeast"},["RU_SAFARI_ZONE_NORTHWEST"]={"rainforest",-60.0,-20.0,40,40,"SafariZone_Northeast","SafariZone_Northwest"},["RU_SAFARI_ZONE_SOUTHEAST"]={"rainforest",-20.0,20.0,40,40,"SafariZone_Northeast","SafariZone_Southeast"},["RU_SAFARI_ZONE_SOUTHWEST"]={"rainforest",-60.0,20.0,40,40,"SafariZone_Northeast","SafariZone_Southwest"},["RU_SKY_PILLAR_OUTSIDE"]={"mountain-island",-14.0,-11.5,28,23,"SkyPillar_Outside","SkyPillar_Outside"},["RU_SKY_PILLAR_TOP"]={"mountain-island",-13.5,-12.0,27,24,"SkyPillar_Top","SkyPillar_Top"},["RU_SOOTOPOLIS_CITY"]={"crater",-30.0,-30.0,60,60,"SootopolisCity","SootopolisCity"},["RU_SOUTHERN_ISLAND_EXTERIOR"]={"coast",-16.5,-15.0,33,30,"SouthernIsland_Exterior","SouthernIsland_Exterior"},["SA_ROUTE111"]={"corridor",0,0,40,140,"Route111","Route111"},["SA_MAUVILLE_CITY"]={"corridor",0,140,40,20,"Route111","MauvilleCity"},["SA_ROUTE113"]={"corridor",-100,0,100,20,"Route111","Route113"},["SA_ROUTE112"]={"corridor",-40,20,40,60,"Route111","Route112"},["SA_ROUTE110"]={"corridor",0,160,40,100,"Route111","Route110"},["SA_ROUTE117"]={"corridor",-60,140,60,20,"Route111","Route117"},["SA_ROUTE118"]={"corridor",40,140,80,20,"Route111","Route118"},["SA_FALLARBOR_TOWN"]={"corridor",-120,0,20,20,"Route111","FallarborTown"},["SA_LAVARIDGE_TOWN"]={"corridor",-60,60,20,20,"Route111","LavaridgeTown"},["SA_SLATEPORT_CITY"]={"coast",0,260,40,60,"Route111","SlateportCity"},["SA_ROUTE103"]={"lowland",-80,220,80,20,"Route111","Route103"},["SA_VERDANTURF_TOWN"]={"corridor",-80,140,20,20,"Route111","VerdanturfTown"},["SA_ROUTE119"]={"rainforest",80,0,40,140,"Route111","Route119"},["SA_ROUTE123"]={"uplands",120,140,140,20,"Route111","Route123"},["SA_ROUTE114"]={"uplands",-160,0,40,80,"Route111","Route114"},["SA_ROUTE109"]={"coast",0,320,40,60,"Route111","Route109"},["SA_ROUTE134"]={"ocean",40,260,80,40,"Route111","Route134"},["SA_OLDALE_TOWN"]={"lowland",-80,240,20,20,"Route111","OldaleTown"},["SA_ROUTE116"]={"lowland",-160,120,100,20,"Route111","Route116"},["SA_FORTREE_CITY"]={"rainforest",120,0,40,20,"Route111","FortreeCity"},["SA_ROUTE122"]={"ocean",220,100,40,40,"Route111","Route122"},["SA_ROUTE115"]={"coast",-200,40,40,80,"Route111","Route115"},["SA_ROUTE108"]={"coast",-60,360,60,20,"Route111","Route108"},["SA_ROUTE133"]={"ocean",120,260,80,40,"Route111","Route133"},["SA_ROUTE101"]={"lowland",-80,260,20,20,"Route111","Route101"},["SA_ROUTE102"]={"lowland",-130,240,50,20,"Route111","Route102"},["SA_RUSTBORO_CITY"]={"lowland",-200,120,40,60,"Route111","RustboroCity"},["SA_ROUTE120"]={"rainforest",160,0,40,100,"Route111","Route120"},["SA_ROUTE121"]={"rainforest",200,80,80,20,"Route111","Route121"},["SA_ROUTE107"]={"coast",-120,360,60,20,"Route111","Route107"},["SA_ROUTE132"]={"stilt-town",200,260,80,40,"Route111","Route132"},["SA_LITTLEROOT_TOWN"]={"lowland",-80,280,20,20,"Route111","LittlerootTown"},["SA_PETALBURG_CITY"]={"lowland",-160,230,30,30,"Route111","PetalburgCity"},["SA_ROUTE104"]={"lowland",-200,180,40,80,"Route111","Route104"},["SA_LILYCOVE_CITY"]={"port",280,70,80,40,"Route111","LilycoveCity"},["SA_DEWFORD_TOWN"]={"coast",-140,360,20,20,"Route111","DewfordTown"},["SA_PACIFIDLOG_TOWN"]={"stilt-town",280,260,20,40,"Route111","PacifidlogTown"},["SA_ROUTE105"]={"coast",-200,260,40,80,"Route111","Route105"},["SA_ROUTE124"]={"ocean",360,60,80,80,"Route111","Route124"},["SA_ROUTE106"]={"coast",-200,340,80,20,"Route111","Route106"},["SA_ROUTE131"]={"stilt-town",300,260,60,40,"Route111","Route131"},["SA_ROUTE126"]={"ocean",360,140,80,80,"Route111","Route126"},["SA_ROUTE125"]={"ocean",440,60,80,40,"Route111","Route125"},["SA_MOSSDEEP_CITY"]={"ocean",440,100,80,40,"Route111","MossdeepCity"},["SA_ROUTE130"]={"ocean",360,260,80,40,"Route111","Route130"},["SA_ROUTE127"]={"ocean",440,140,80,80,"Route111","Route127"},["SA_ROUTE129"]={"ocean",440,260,80,40,"Route111","Route129"},["SA_ROUTE128"]={"ocean",440,220,120,40,"Route111","Route128"},["SA_EVER_GRANDE_CITY"]={"ocean",560,180,40,80,"Route111","EverGrandeCity"},["SA_ABANDONED_SHIP_DECK"]={"ocean",-11.5,-10.5,23,21,"AbandonedShip_Deck","AbandonedShip_Deck"},["SA_BATTLE_TOWER_OUTSIDE"]={"ocean",-14.5,-15.0,29,30,"BattleTower_Outside","BattleTower_Outside"},["SA_JAGGED_PASS"]={"volcanic",-15.0,-23.0,30,46,"JaggedPass","JaggedPass"},["SA_MT_CHIMNEY"]={"volcanic",-20.0,-23.5,40,47,"MtChimney","MtChimney"},["SA_MT_PYRE_EXTERIOR"]={"mountain-island",-19.0,-25.5,38,51,"MtPyre_Exterior","MtPyre_Exterior"},["SA_MT_PYRE_SUMMIT"]={"mountain-island",-25.0,-18.5,50,37,"MtPyre_Summit","MtPyre_Summit"},["SA_PETALBURG_WOODS"]={"dense-woods",-24.0,-22.0,48,44,"PetalburgWoods","PetalburgWoods"},["SA_SAFARI_ZONE_NORTHEAST"]={"rainforest",-20.0,-20.0,40,40,"SafariZone_Northeast","SafariZone_Northeast"},["SA_SAFARI_ZONE_NORTHWEST"]={"rainforest",-60.0,-20.0,40,40,"SafariZone_Northeast","SafariZone_Northwest"},["SA_SAFARI_ZONE_SOUTHEAST"]={"rainforest",-20.0,20.0,40,40,"SafariZone_Northeast","SafariZone_Southeast"},["SA_SAFARI_ZONE_SOUTHWEST"]={"rainforest",-60.0,20.0,40,40,"SafariZone_Northeast","SafariZone_Southwest"},["SA_SKY_PILLAR_OUTSIDE"]={"mountain-island",-14.0,-11.5,28,23,"SkyPillar_Outside","SkyPillar_Outside"},["SA_SKY_PILLAR_TOP"]={"mountain-island",-13.5,-12.0,27,24,"SkyPillar_Top","SkyPillar_Top"},["SA_SOOTOPOLIS_CITY"]={"crater",-30.0,-30.0,60,60,"SootopolisCity","SootopolisCity"},["SA_SOUTHERN_ISLAND_EXTERIOR"]={"coast",-16.5,-15.0,33,30,"SouthernIsland_Exterior","SouthernIsland_Exterior"},["EM_ROUTE111"]={"corridor",0,0,40,140,"Route111","Route111"},["EM_MAUVILLE_CITY"]={"corridor",0,140,40,20,"Route111","MauvilleCity"},["EM_ROUTE113"]={"corridor",-100,0,100,20,"Route111","Route113"},["EM_ROUTE112"]={"corridor",-40,20,40,60,"Route111","Route112"},["EM_ROUTE110"]={"corridor",0,160,40,100,"Route111","Route110"},["EM_ROUTE117"]={"corridor",-60,140,60,20,"Route111","Route117"},["EM_ROUTE118"]={"corridor",40,140,80,20,"Route111","Route118"},["EM_FALLARBOR_TOWN"]={"corridor",-120,0,20,20,"Route111","FallarborTown"},["EM_LAVARIDGE_TOWN"]={"corridor",-60,60,20,20,"Route111","LavaridgeTown"},["EM_SLATEPORT_CITY"]={"coast",0,260,40,60,"Route111","SlateportCity"},["EM_ROUTE103"]={"lowland",-80,220,80,22,"Route111","Route103"},["EM_VERDANTURF_TOWN"]={"corridor",-80,140,20,20,"Route111","VerdanturfTown"},["EM_ROUTE119"]={"rainforest",80,0,40,140,"Route111","Route119"},["EM_ROUTE123"]={"uplands",120,140,140,20,"Route111","Route123"},["EM_ROUTE114"]={"uplands",-160,0,40,80,"Route111","Route114"},["EM_ROUTE109"]={"coast",0,320,40,63,"Route111","Route109"},["EM_ROUTE134"]={"ocean",40,260,80,40,"Route111","Route134"},["EM_OLDALE_TOWN"]={"lowland",-80,242,20,20,"Route111","OldaleTown"},["EM_ROUTE116"]={"lowland",-160,120,100,20,"Route111","Route116"},["EM_FORTREE_CITY"]={"rainforest",120,0,40,20,"Route111","FortreeCity"},["EM_ROUTE122"]={"ocean",220,100,40,40,"Route111","Route122"},["EM_ROUTE115"]={"coast",-200,40,40,80,"Route111","Route115"},["EM_ROUTE108"]={"coast",-60,360,60,20,"Route111","Route108"},["EM_ROUTE133"]={"ocean",120,260,80,40,"Route111","Route133"},["EM_ROUTE101"]={"lowland",-80,262,20,20,"Route111","Route101"},["EM_ROUTE102"]={"lowland",-130,242,50,20,"Route111","Route102"},["EM_RUSTBORO_CITY"]={"lowland",-200,120,40,60,"Route111","RustboroCity"},["EM_ROUTE120"]={"rainforest",160,0,40,100,"Route111","Route120"},["EM_ROUTE121"]={"rainforest",200,80,80,20,"Route111","Route121"},["EM_ROUTE107"]={"coast",-120,360,60,20,"Route111","Route107"},["EM_ROUTE132"]={"stilt-town",200,260,80,40,"Route111","Route132"},["EM_LITTLEROOT_TOWN"]={"lowland",-80,282,20,20,"Route111","LittlerootTown"},["EM_PETALBURG_CITY"]={"lowland",-160,232,30,30,"Route111","PetalburgCity"},["EM_ROUTE104"]={"lowland",-200,180,40,80,"Route111","Route104"},["EM_LILYCOVE_CITY"]={"port",280,70,80,40,"Route111","LilycoveCity"},["EM_DEWFORD_TOWN"]={"coast",-140,360,20,20,"Route111","DewfordTown"},["EM_PACIFIDLOG_TOWN"]={"stilt-town",280,260,20,40,"Route111","PacifidlogTown"},["EM_ROUTE105"]={"coast",-200,260,40,80,"Route111","Route105"},["EM_ROUTE124"]={"ocean",360,60,80,80,"Route111","Route124"},["EM_ROUTE106"]={"coast",-200,340,80,20,"Route111","Route106"},["EM_ROUTE131"]={"stilt-town",300,260,60,40,"Route111","Route131"},["EM_ROUTE126"]={"ocean",360,140,80,80,"Route111","Route126"},["EM_ROUTE125"]={"ocean",440,60,80,40,"Route111","Route125"},["EM_MOSSDEEP_CITY"]={"ocean",440,100,80,40,"Route111","MossdeepCity"},["EM_ROUTE130"]={"ocean",360,260,80,40,"Route111","Route130"},["EM_ROUTE127"]={"ocean",440,140,80,80,"Route111","Route127"},["EM_ROUTE129"]={"ocean",440,260,80,40,"Route111","Route129"},["EM_ROUTE128"]={"ocean",440,220,120,40,"Route111","Route128"},["EM_EVER_GRANDE_CITY"]={"ocean",560,180,40,80,"Route111","EverGrandeCity"},["EM_ABANDONED_SHIP_DECK"]={"ocean",-11.5,-10.5,23,21,"AbandonedShip_Deck","AbandonedShip_Deck"},["EM_BATTLE_FRONTIER_OUTSIDE_EAST"]={"ocean",-36.0,-36.0,72,72,"BattleFrontier_OutsideEast","BattleFrontier_OutsideEast"},["EM_BATTLE_FRONTIER_OUTSIDE_WEST"]={"ocean",-92.0,-36.0,56,72,"BattleFrontier_OutsideEast","BattleFrontier_OutsideWest"},["EM_BIRTH_ISLAND_EXTERIOR"]={"coast",-15.0,-15.0,30,30,"BirthIsland_Exterior","BirthIsland_Exterior"},["EM_BIRTH_ISLAND_HARBOR"]={"coast",-8.5,-6.5,17,13,"BirthIsland_Harbor","BirthIsland_Harbor"},["EM_FARAWAY_ISLAND_ENTRANCE"]={"coast",-17.0,-23.0,34,46,"FarawayIsland_Entrance","FarawayIsland_Entrance"},["EM_FARAWAY_ISLAND_INTERIOR"]={"dense-woods",-14.5,-13.0,29,26,"FarawayIsland_Interior","FarawayIsland_Interior"},["EM_JAGGED_PASS"]={"volcanic",-15.0,-23.0,30,46,"JaggedPass","JaggedPass"},["EM_MT_CHIMNEY"]={"volcanic",-20.0,-23.5,40,47,"MtChimney","MtChimney"},["EM_MT_PYRE_EXTERIOR"]={"mountain-island",-19.0,-25.5,38,51,"MtPyre_Exterior","MtPyre_Exterior"},["EM_MT_PYRE_SUMMIT"]={"mountain-island",-25.0,-18.5,50,37,"MtPyre_Summit","MtPyre_Summit"},["EM_NAVEL_ROCK_EXTERIOR"]={"mountain-island",-10.5,-12.0,21,24,"NavelRock_Exterior","NavelRock_Exterior"},["EM_NAVEL_ROCK_HARBOR"]={"mountain-island",-8.5,-6.5,17,13,"NavelRock_Harbor","NavelRock_Harbor"},["EM_NAVEL_ROCK_TOP"]={"mountain-island",-12.5,-14.0,25,28,"NavelRock_Top","NavelRock_Top"},["EM_PETALBURG_WOODS"]={"dense-woods",-24.0,-22.0,48,44,"PetalburgWoods","PetalburgWoods"},["EM_SAFARI_ZONE_NORTH"]={"rainforest",-20.0,-20.0,40,40,"SafariZone_North","SafariZone_North"},["EM_SAFARI_ZONE_NORTHWEST"]={"rainforest",-60.0,-20.0,40,40,"SafariZone_North","SafariZone_Northwest"},["EM_SAFARI_ZONE_SOUTH"]={"rainforest",-20.0,20.0,40,40,"SafariZone_North","SafariZone_South"},["EM_SAFARI_ZONE_NORTHEAST"]={"rainforest",20.0,-20.0,40,40,"SafariZone_North","SafariZone_Northeast"},["EM_SAFARI_ZONE_SOUTHWEST"]={"rainforest",-60.0,20.0,40,40,"SafariZone_North","SafariZone_Southwest"},["EM_SAFARI_ZONE_SOUTHEAST"]={"rainforest",20.0,20.0,40,40,"SafariZone_North","SafariZone_Southeast"},["EM_SKY_PILLAR_OUTSIDE"]={"mountain-island",-14.0,-11.5,28,23,"SkyPillar_Outside","SkyPillar_Outside"},["EM_SKY_PILLAR_TOP"]={"mountain-island",-13.5,-12.0,27,24,"SkyPillar_Top","SkyPillar_Top"},["EM_SOOTOPOLIS_CITY"]={"crater",-30.0,-30.0,60,60,"SootopolisCity","SootopolisCity"},["EM_SOUTHERN_ISLAND_EXTERIOR"]={"coast",-16.5,-15.0,33,30,"SouthernIsland_Exterior","SouthernIsland_Exterior"}}
local sets={["lowland"]={"lowland-far-r2.png","lowland-middle-r1.png","lowland-near-r3.png"},["dense-woods"]={"lowland-far-r2.png","dense-woods-middle-r2.png","lowland-near-r3.png"},["rainforest"]={"rainforest-far-r1.png","rainforest-middle-r3.png","rainforest-near-r2.png"},["ash"]={"ash-far-r1.png","ash-middle-r3.png","ash-near-r1.png"},["uplands"]={"uplands-far-r1.png","lowland-middle-r1.png","lowland-near-r3.png"},["volcanic"]={"volcanic-far-r2.png","volcanic-middle-r2.png","volcanic-near-r2.png"},["desert"]={"desert-far-r2.png","desert-middle-r2.png","desert-near-r3.png"},["crater"]={"crater-far-r1.png","crater-middle-r1.png","crater-near-r1.png"},["coast"]={"coast-far-r1.png","coast-middle-r1.png","coast-near-r1.png"},["ocean"]={"ocean-far-r1.png"},["rural"]={"lowland-far-r2.png","rural-middle-r1.png","lowland-near-r3.png"},["inland-city"]={"lowland-far-r2.png","inland-city-middle-r1.png","lowland-near-r3.png"},["port"]={"coast-far-r1.png","port-middle-r1.png","coast-near-r1.png"},["canopy-town"]={"rainforest-far-r1.png","canopy-town-middle-r2.png","rainforest-near-r2.png"},["stilt-town"]={"stilt-town-far-r6.png","stilt-town-middle-r8.png"},["frontier"]={"coast-far-r1.png","frontier-middle-r1.png","coast-near-r1.png"},["mountain-island"]={"mountain-island-far-r1.png","lowland-middle-r1.png","coast-near-r1.png"},["corridor"]={"corridor-r2.png"}}
local H={};H.__index=H
function H.new()
 local shader=love.graphics.newShader([[
 varying highp vec3 world;
 uniform highp mat4 vp;
 uniform highp vec3 anchor;
 #ifdef VERTEX
 vec4 position(mat4 transform_projection,vec4 p){world=p.xyz+anchor;vec4 clip=vp*vec4(world,1.);if(clip.w>0.)clip.z=clip.w*.99999;return clip;}
 #endif
 #ifdef PIXEL
 uniform highp vec3 eye;
 uniform highp vec3 curve;
 uniform highp vec2 fogCenter;
 uniform vec3 fogColor;
 uniform vec3 lightingMul;
 uniform vec3 lightingAdd;
 uniform bool enabled;
 uniform bool strictTerrain;
 uniform float scaleHeight;
 uniform bool groundRay; uniform highp float seaLevel; uniform highp float seaSlope; uniform bool waterContact; uniform bool inlandContact;
 uniform float fogMaximum;
 vec4 effect(vec4 color,Image tex,vec2 uv,vec2 screen){
  if(world.y < seaLevel-.06 && (eye.y-world.y)>seaSlope*length(world.xz-eye.xz)) discard;
  vec4 c=Texel(tex,uv);if(c.a<.01)discard;
  // Blend the inland foot only. Marine contact retains its own projection.
  if(inlandContact) c.a*=smoothstep(-.06,.032*length(world.xz-eye.xz),world.y-seaLevel);
  if(waterContact && world.y<seaLevel){
    highp float slope=(eye.y-world.y)/max(.01,length(world.xz-eye.xz));
    c.a*=1.-smoothstep(.78*seaSlope,seaSlope,slope);
  }
  c.rgb=clamp(c.rgb*lightingMul+lightingAdd,0.,1.);
  float d=length(world.xz-eye.xz);
  if(enabled){
   if(strictTerrain){d=length(world.xz-fogCenter);if(d>=curve.z)discard;float tail=clamp((d-curve.y)/max(.001,curve.z-curve.y),0.,1.);float fog=.92*clamp((d-curve.x)/max(.001,curve.y-curve.x),0.,1.)+.08*tail;c.rgb=mix(c.rgb,fogColor,fog);c.a*=1.-tail;}
   else{
    // Artwork extends below the fixed world ground datum. Fog must stop at
    // the ray's ground intersection, not integrate fictitious underground air.
    float rayEnd=1.;
    if(groundRay && world.y<anchor.y && eye.y>anchor.y)
      rayEnd=clamp((eye.y-anchor.y)/max(.001,eye.y-world.y),0.,1.);
    vec3 airEnd=mix(eye,world,rayEnd);
    if(groundRay)d=length(airEnd.xz-eye.xz);
    float integral=0.;
    for(int i=0;i<8;i++){float t=(float(i)+.5)/8.;float y=mix(eye.y,airEnd.y,t)-anchor.y;integral+=exp(-max(0.,y)/scaleHeight)/8.;}
    float density=-log(.08)/max(.001,curve.y-curve.x);
    float amount=1.-exp(-density*max(0.,d-curve.x)*integral);
    if(groundRay)amount=min(fogMaximum,amount);
    c.rgb=mix(c.rgb,fogColor,amount);
   }
  }
  return c*color;
 }
 #endif
 ]])


 return setmetatable({shader=shader,layers={}},H)
end
function H:clear()
 for _,l in ipairs(self.layers)do l.mesh:release();l.image:release() end
 self.layers={};self.family=nil
end
local fmt={{'VertexPosition','float',3},{'VertexTexCoord','float',2}}
function H:load(f)
 self:clear()
 for i,n in ipairs(sets[f])do
  local data=love.filesystem.newFileData(assert(V.mod:read('assets/hoenn-horizons/'..n)),n)
  local im=love.graphics.newImage(data,{mipmaps=true});data:release()
  im:setFilter('linear','linear');im:setWrap('clamp','clamp')
  local w,h=im:getDimensions()
  local tw,th=w,h
  -- Preserve authored coordinates and datum. Sample the HD ring from first to last texel centre.
  if w==4096 and h==1365 and (n=='stilt-town-far-r6.png' or n=='stilt-town-middle-r8.png' or n=='ocean-far-r1.png') then
   w,h=2172,724
   im:setFilter('linear','linear',4)
   im:setMipmapFilter('linear',.35)
  end
  local radius=({220,110,65})[i]
  local datum=f=='corridor' and 581 or ({630,611,612})[i]
  if f=='stilt-town' then datum=({451,502})[i] end
  if f=='lowland' or f=='uplands' then datum=({604,432,581})[i] end
  if f=='rainforest' or f=='dense-woods' then datum=({566,258,560})[i] end
  if f=='coast' or f=='port' or f=='frontier' then datum=({579,505,472})[i] end
  if f=='crater' then datum=({537,475,428})[i] end
  if f=='mountain-island' then datum=({465,430,492})[i] end
  if f=='volcanic' then datum=({602,526,557})[i] end
  if f=='ocean' then datum=581 end
  local v={}
  for j=0,256 do
   local a=(j%256)*math.pi/128
   for _,y in ipairs({0,h-1})do
    v[#v+1]={math.sin(a)*radius,(datum-y)*2*math.pi*radius/w,-math.cos(a)*radius,(j/256*(tw-1)+.5)/tw,(y==0 and .5 or th-.5)/th}
   end
  end
  local mesh=love.graphics.newMesh(fmt,v,'strip','static');mesh:setTexture(im)
  self.layers[i]={mesh=mesh,image=im}
 end
 self.family=f
end
-- Horizontal distances from contiguous landscape footprints in world cells.
-- Full original rings retain their original radius and texel pitch.
local areas={
 {'corridor',20,73,{-40,0,40,140},{-120,0,-40,20},{-60,60,-40,80},{-80,140,120,160},{0,160,40,260}},
 {'uplands',20,90,{-160,0,-120,80},{120,140,260,160}},
 {'lowland',-128,225,{-200,120,-160,260},{-160,120,-60,140},{-160,232,-80,252},{-80,220,0,242},{-80,240,-60,302}},
 {'rainforest',145,65,{80,0,120,140},{120,0,200,20},{160,20,200,100},{200,80,280,100}},
 {'coast',-90,340,{-200,40,-160,120},{-200,260,-160,360},{-200,360,0,400},{0,260,40,360}},
 {'port',320,90,{280,70,360,110}},
 {'ocean',0,0,{360,60,600,300},{220,100,260,140},{40,260,200,300}},
 {'stilt-town',270,270,{200,260,360,300}}
}
local function nearby(x,z)
 local out={}
 for _,a in ipairs(areas)do
  local d=1e9
  for j=4,#a do
   local r=a[j]
   local u,v=math.max(0,r[1]-x,x-r[3]),math.max(0,r[2]-z,z-r[4])
   d=math.min(d,u*u+v*v)
  end
  if d<24*24 then out[a[1]]={a[2],a[3],math.sqrt(d)}end
 end
 return out
end

function H:composite(host,view,vp,eye,m)
 if host and type(host.compositeHorizonV1)=='function' then
  return host:compositeHorizonV1(self,view,vp,eye,m)
 end
 return self:draw(view,vp,eye,m)
end
local function sea(self,view,vp,eye,row)
 local water=view.surfaceWater
 if water then water.seaDrawn=false end
 local m=row[7]
 if not (row[1]=='ocean' or row[1]=='coast' or row[1]=='stilt-town' or row[1]=='port' or m=='Route110' or m=='Route104' or m=='Route121' or m=='Route123' or row[1]=='mountain-island' or row[1]=='frontier' or row[1]=='crater') then return end
 local native=water and water.ready and water.level and water
 local y=native and native.level or 0
 if y>=eye[2] then return end
 local g=love.graphics
 if not self.back then
  self.back=g.newShader([[
   uniform highp mat4 vp;
   uniform highp vec3 origin;
   varying highp vec2 flashWorldXZ;
   varying highp float v_y;
   #ifdef VERTEX
   vec4 position(mat4 m,vec4 p){
    vec3 w=p.xyz+origin;flashWorldXZ=w.xz;v_y=w.y;
    vec4 clip=vp*vec4(w,1.);clip.z=clip.w*.999999;return clip;
   }
   #endif
   #ifdef PIXEL
   uniform highp vec3 curve;
   uniform vec3 mist;
   uniform vec3 mul;
   uniform vec3 add;
   uniform bool enabled;
   uniform bool enhanced;
   uniform highp vec4 seamOther;
   uniform Image seamField;
   uniform bool seamBank;
   #endif
   
#ifdef PIXEL
uniform Image labField;
uniform Image labSprite;
uniform Image pondView;
uniform highp mat4 pondVP;
uniform highp vec2 pondParams;
uniform highp vec2 mirrorSize;
uniform float labScale;
uniform float mirrorY;
uniform highp vec2 heightRange;
uniform highp vec2 phaseOffset;
uniform highp vec4 labMap;
uniform highp vec4 labTime;
uniform highp vec2 labOrigin;
uniform highp vec3 labEye;
uniform vec3 labControls;
highp float lace(highp vec2 p,highp float t){
 highp vec2 a=p+0.37*sin(p.yx*1.37+vec2(t,-t*.73));
 highp float s=sin(a.x+t*.4)+sin(a.y-t*.5)+.55*sin(a.x+a.y*1.2+t*.24);
 return 1.-smoothstep(.035,.24,abs(s));
}
#define v_up 1.0
#define v_darkXZ (flashWorldXZ-labOrigin)
float localMirror=0.;
vec3 labColor(vec3 src, highp vec2 sc){
 if(labTime.w<.5)return src;
 if(v_up>.65 && (v_up<.99 || src.b-max(src.r,src.g)<=.035))return src;
 // The fan is recessed to prevent z-fighting. Reflect on the actual sea plane.
 bool fill=labTime.w>1.5;
 highp float waterY=fill && labTime.w<2.5?heightRange.x:v_y;
 if(!fill && (waterY<heightRange.x-.025 || waterY>heightRange.x+heightRange.y+.82))return src;
 highp vec2 localP=v_darkXZ;
 
  highp vec2 p=localP+labOrigin;
 highp vec3 delta=labEye-vec3(p.x,waterY,p.y);
 highp float d2=dot(delta,delta);
 // The distant Classic lens and raised follow rigs still focus on nearby water.
 highp float highEye=smoothstep(1.6,7.,delta.y);
 highp float dist=max(0.,sqrt(d2)-highEye*min(23.,delta.y*1.21));
 // Keep enhanced base colour through the fog.
 p+=phaseOffset;
 vec4 f=fill?vec4(1.,1.,0.,1.):Texel(labField,localP*labMap.xy);
 highp float dy=fill?0.:waterY-(heightRange.x+f.b*heightRange.y);
 
 if(labMap.w>.5){
  vec2 size=1./labMap.xy;
  vec2 edge=clamp(localP,vec2(.5),size-.5);
  vec4 shore=Texel(labField,edge*labMap.xy);
  float span=length(max(abs(edge-localP)-.5,vec2(0.)));
  float influence=1.-smoothstep(0.,4.,span);
  f.r=mix(.48,shore.g>.45?min(.085,shore.r):.085,influence);
  // Continue the actual southern edge of the water cell under this ray.
  // Select by world ownership, independent of which side owns the camera.
  if(seamBank && localP.y>=size.y){
    bool owned=localP.x>=0. && localP.x<size.x;
    if(!owned && seamOther.z>0.){
      highp vec2 otherP=flashWorldXZ-seamOther.xy;
      if(otherP.x>=0. && otherP.x<seamOther.z && otherP.y>=seamOther.w){
        shore=Texel(seamField,vec2(otherP.x,seamOther.w-.5)/seamOther.zw);
        owned=true;
      }
    }
    if(owned){
      // The existing bed uses a five-cell depth radius. End at the same open-sea depth.
      float distanceOffshore=localP.y-size.y;
      f.r=mix(shore.r,.48,smoothstep(0.,5.,distanceOffshore));
      // A dry border texel has zero depth. Never fall back to the wrong map.'s sea.
    }
  }
 }
 
 highp float t=labTime.x;
 float fine=1.-smoothstep(4.,15.,dist);
 float fade=1.-smoothstep(15.,32.,dist);
 float sun=labTime.y*f.a;
 if(v_up<.65 && dy>.006 && fine>0. && sun>.01){
   float mask=smoothstep(.16,.6,f.g)*(1.-smoothstep(.04,.78,dy));
   float glow=lace(p*7.+dy*vec2(2.,8.),t);
   return src+vec3(.065,.19,.18)*sun*mask*fine*(.16+glow)*labControls.y;
 }
 if(v_up<.99 || abs(dy)>.024 || f.g<.45)return src;
 // Preserve foam and non-water pixels of mixed tiles.
 float water=smoothstep(.035,.145,src.b-max(src.r,src.g));
 if(water<=0.)return src;
 float depth=smoothstep(.0,.96,f.r);
 if(labControls.z>.5)return mix(vec3(1.,.83,.14),vec3(.02,.14,.58),depth);
 // Indigo water with broken, stepped silver crests. Pattern is fixed to the world.
 highp vec2 q=floor(p*32.)/32.;
 if(labTime.z>.01)q=vec2(q.y,-q.x);
 float shoal=1.-smoothstep(.08,.72,f.r);
 float shelf=smoothstep(.38,.93,shoal)*labControls.x;
 vec3 blue=mix(vec3(.095,.19,.43),vec3(.185,.385,.70),1.-depth);
 blue+=vec3(.074,.105,.123)*shelf;
 float glint=0.;
 if(fine>0.){
  highp float row=q.y*6.+.48*sin(q.x*2.7+q.y*2.+t*.82)+.18*sin(q.x*5.-t*.62);
  highp float drift=t*(1.1+labTime.z);
  float swell=sin(row*1.73+drift)+.52*sin(row*3.3-q.x*1.6-drift*.64);
  float cloud=sin(q.x*2.2+row*.43-drift*.52)*sin(q.x*1.65-row*.19+t*.42);
  glint=smoothstep(1.22,1.43,swell)*smoothstep(.06,.60,cloud+.16);
  float thread=(1.-smoothstep(.055,.18,abs(sin(row*2.1-drift))))*smoothstep(.47,.84,cloud);
  blue+=vec3(.021,.03,.046)*fine*(floor(swell*1.9)*.5+.44*cloud);
  blue+=vec3(.41,.46,.43)*fine*sun*(glint*.86+thread*.39);
 }
 blue+=vec3(.11,.16,.22)*smoothstep(.94,.995,shoal)*(.7+.3*fine*sin(q.x*6.+q.y*6.+t));
 blue+=(src-vec3(.25,.46,.82))*.24;
 vec3 outWater=mix(src,clamp(blue*mix(.55,1.,f.a),0.,1.),water);
 if(pondParams.y>0. && abs(waterY-pondParams.x)<.018){
   highp vec4 projected=pondVP*vec4(localP.x+labOrigin.x,pondParams.x,localP.y+labOrigin.y,1.);
   highp vec2 uv=projected.xy/max(.0001,projected.w)*.5+.5;
   highp float line=p.y*5.+p.x*1.2;
   uv+=fine*min(vec2(.00025,.00018),vec2(.30)/mirrorSize)*vec2(sin(line*.76+t*.8),sin(line*1.42-t*.65+p.x));
   vec4 mirrorSample=Texel(pondView,clamp(uv,.002,.998));
   vec3 scenery=mirrorSample.rgb;
   float grazing=1.-clamp(delta.y/max(dist,.001),0.,1.);
   float strength=(.16+.68*grazing*grazing+.23*highEye*(1.-grazing))*water*fade;
   strength*=smoothstep(.0,.035,min(min(uv.x,uv.y),min(1.-uv.x,1.-uv.y)));
   float border=smoothstep(.0,.035,min(min(uv.x,uv.y),min(1.-uv.x,1.-uv.y)));
   strength+=max(0.,.86-strength)*water*fade*(1.-mirrorSample.a)*border;
   strength*=step(.0001,projected.w);
   localMirror=strength*pondParams.y;
   outWater=mix(outWater,scenery*vec3(.79,.88,.99),strength*pondParams.y);
 }
 if(labScale>0. && fine>0. && water>.12 && abs(waterY-mirrorY)<.015){
   highp vec2 uv=sc/mirrorSize;
   highp float line=floor((q.y+.12*q.x)*36.);
   uv.x+=.0027*sin(line*.75+t*3.)+.0021*sin(line*2.52-t*2.1);
   uv.y+=.0015*sin(line*1.6+q.x+t*2.);
   vec4 ink=Texel(labSprite,uv);
   float amount=labScale*ink.a*water*fine*(.71+.075*sin(line*.9+t));
   vec3 pigment=ink.rgb*vec3(.84,.89,.98)+vec3(.035,.049,.09);
   outWater=mix(outWater,pigment,amount);
   outWater+=vec3(.32,.42,.52)*glint*ink.a*.42*sun*labScale;
 }
 // Match the live weather envelope. Do not brighten terrain, foam or dry tiles.
 if(labMap.z>0.)outWater+=vec3(.18,.23,.30)*labMap.z*water*fade*(.58+.42*glint);
 return outWater;
}
#endif

   #ifdef PIXEL
   vec4 effect(vec4 col,Image tex,vec2 uv,vec2 sc){
    float d=length(flashWorldXZ-origin.xz);
    vec3 b=enhanced?labColor(vec3(.28,.49,.89),sc):vec3(.19,.34,.68);
    float f=enabled?.92*clamp((d-curve.x)/max(.001,curve.y-curve.x),0.,1.)+.08*clamp((d-curve.y)/max(.001,curve.z-curve.y),0.,1.):0.;
    vec3 lit=clamp(b*mul+add,0.,1.);
    // Grazing sea reflects sky even outside the finite reflection buffer.
    float incidence=1.-clamp(abs(labEye.y-origin.y)/max(d,.01),0.,1.);
    float grazing=pow(incidence,5.);
    float lost=smoothstep(15.,32.,d);
    vec3 skyReflect=mist*vec3(.72,.83,.97);
    vec3 seaMist=mist*mix(vec3(1.),vec3(.935,.944,.932),smoothstep(.70,.98,f));
    return vec4(mix(mix(lit,skyReflect,min(1.,grazing*lost/max(.001,1.-localMirror))),seaMist,f),1.);
   }
   #endif
  ]])
  local verts,indices={},{}
  local grid={-256,-128,-72,-48,-24,-12,-6,-3,-1,0,1,3,6,12,24,48,72,128,256}
  local n=#grid
  for j,z in ipairs(grid)do for i,x in ipairs(grid)do
   verts[#verts+1]={x,0,z,0,0}
   local k=#verts
   if i<n and j<n then for _,v in ipairs({k,k+1,k+n,k+n,k+1,k+n+1})do indices[#indices+1]=v end end
  end end
  self.plane=g.newMesh(fmt,verts,'triangles','static');self.plane:setVertexMap(indices)
 end
 local p=self.back
 local function send(n,v)if p:hasUniform(n)then p:send(n,v)end end
 p:send('vp','row',vp);p:send('origin',{eye[1],y,eye[3]})
 local fg=view.fogFrame
 send('curve',{fg.start,fg.finish,fg.far});send('mist',fg.color);send('enabled',fg.enabled)
 send('mul',view.worldLighting.mul);send('add',view.worldLighting.add)
 send('enhanced',not not native)
 send('labEye',eye);local bank=native and native.rows[1]
 if native then
  for _,r in ipairs(native.rows)do if r.instance.id==view.scene.rootId then bank=r;break end end
 end
  local field=bank and bank.blueWater
 if field and field.image then send('labField',field.image) end
 local id=view.scene.rootId
 local adjacent=id=='EM_ROUTE132' and 'EM_ROUTE133' or id=='EM_ROUTE133' and 'EM_ROUTE132'
 local enabled=adjacent and field and field.image and field.h==40 and field.w==80
 local other=nil
 if enabled then
  for _,r in ipairs(native.rows)do
   local d=r.blueWater
   if r.instance.id==adjacent and r.oz==bank.oz and math.abs(r.ox-bank.ox)==80
    and d and d.image and d.w==80 and d.h==40 then other=r;break end
  end
 end
 send('seamBank',not not enabled)
 send('seamOther',other and {other.ox,other.oz,80,40} or {0,0,0,0})
 if field and field.image then send('seamField',other and other.blueWater.image or field.image) end
 send('labOrigin',bank and {bank.ox,bank.oz} or {0,0})
 send('labMap',{field and 1/field.w or 1,field and 1/field.h or 1,native and native.flash or 0,field and field.image and 1 or 0})
 send('labTime',{native and native.clock or 0,native and native.sun or 0,0,2})
 send('heightRange',{y,1});send('phaseOffset',native and native.phase or {0,0})
 send('labControls',native and native.controls or {0,0,0})
 send('pondParams',{y,native and native.hasWorld and native.weight or 0})
 send('labScale',native and native.hasCards and native.weight or 0)
 send('mirrorY',y);send('mirrorSize',native and native.extent or {1,1})
 if native and native.hasWorld then p:send('pondVP','row',native.reflected);send('pondView',native.world)end
 if native and native.hasCards then send('labSprite',native.sprite) end
 g.setShader(p);g.setDepthMode('lequal',false);g.draw(self.plane)
 if native then native.seaDrawn=true end
 return true
end


function H:water(view,vp,eye)
 self.seaVisible=false
 local row=maps[view.scene.rootId];if not row then return 0 end
 local g=love.graphics;g.push('all');g.setMeshCullMode('none')
 local ok=sea(self,view,vp,eye,row);self.seaVisible=ok
 g.pop()
 return ok and 1 or 0
end






function H:draw(view,vp,eye,m)
 local s=view.scene;local row=maps[s.rootId];self.info='excluded'
 if not row then return 0 end
 local rec=s.rootKey and s.queue and s.queue:get(s.rootKey);local base=view.rs and 0 or rec and rec.query and rec.query.base
 if type(base)~='number' then return 0 end
 local f=row[1]

 local gx,gz=row[2]+eye[1],row[3]+eye[3]+base
 -- Emerald has two extra vertical cells on Route 103. Register the west loop
 -- over the length of the Petalburg approach, with exact endpoints.
 if s.rootId=='EM_PETALBURG_CITY' then gz=gz-2*math.max(0,math.min(1,1-eye[1]/30)) end
 local fg=view.fogFrame;local light=view.worldLighting;local shader=self.shader
 local g=love.graphics;g.push('all');g.setMeshCullMode('none');g.setBlendMode('alpha');g.setDepthMode('lequal',false);g.setShader(shader);g.setColor(1,1,1,1)
 shader:send('vp','row',vp);shader:send('eye',eye)
 shader:send('fogCenter',fg.center);shader:send('curve',{fg.start,fg.finish,fg.far});shader:send('fogColor',fg.color);shader:send('enabled',fg.enabled)
 shader:send('inlandContact',false);shader:send('waterContact',false);shader:send('seaSlope',view.rs and math.max(0,eye[2]+.02)*m/130 or 0);shader:send('seaLevel',math.min(0,view.surfaceWater and view.surfaceWater.ready and view.surfaceWater.level or 0));shader:send('groundRay',true);shader:send('fogMaximum',fg.maximum or .92)
 shader:send('strictTerrain',false);shader:send('scaleHeight',3.2/m)
 shader:send('lightingMul',light.mul);shader:send('lightingAdd',light.add)
 local list=row[6]=='Route111' and nearby(gx,gz) or {[row[1]]={0,0,0}}
 if (s.rootId=='EM_ROUTE121' or s.rootId=='EM_LILYCOVE_CITY') and list.ocean and list.ocean[3]>=21 then list.ocean=nil end
 self.cache=self.cache or {}
 for k,h in pairs(self.cache)do if not list[k] then h:clear();self.cache[k]=nil end end
 local names={}
 for k in pairs(list)do
  if not self.cache[k] then
   local h=setmetatable({layers={}},H);h:load(k);self.cache[k]=h
  end
  names[#names+1]=k
 end
 -- Draw the distant misty peaks behind the detailed islands.
 local order={['stilt-town']=1,coast=2,port=3,ocean=4,corridor=5,uplands=6,lowland=7,rainforest=8}
 table.sort(names,function(a,b)return (order[a] or 0)<(order[b] or 0) end)
 local count=0
 for i=1,3 do
  for _,k in ipairs(names)do
   local l=self.cache[k].layers[i]
   -- Open sea has no land to support the borrowed meadow or beach foreground.
   if (k=='mountain-island' and i>1) or (i==3 and (k=='coast' or k=='frontier' or k=='port')) then l=nil end
   if l then
    local a=list[k]
    local x,z=eye[1],eye[3]
    if k=='corridor' then x=x+20-gx;z=z+73-gz
    elseif i>1 then x=x-(gx-a[1])*.12;z=z-(gz-a[2])*.12 end
    local r=({220,110,65})[i]
    local drop=r*2.15*(a[3]/24)^2
    -- Clip to the projected sea contact instead of slicing the islands at world zero.
    if view.rs and (s.rootId=='RU_BATTLE_TOWER_OUTSIDE' or s.rootId=='SA_BATTLE_TOWER_OUTSIDE') then
     -- The Tower sea sits at 0.1 cells. Project the same ocean contact as Frontier.
     local distance=math.max(1,fg.start+.53*(fg.finish-fg.start))
     local slope=math.min(.024,math.max(0,eye[2]-.1)/distance)
     shader:send('waterContact',slope>0);shader:send('seaSlope',slope)
    elseif not view.rs then
     local marine=k=='ocean' or k=='stilt-town' or k=='port' or k=='frontier' or k=='mountain-island' or k=='coast'
     local water=view.surfaceWater
     local level=water and water.ready and water.level or 0
     local rise=math.max(0,eye[2]-level)
     local range=math.max(1,fg.start+.53*(fg.finish-fg.start))
     -- Elevated island viewpoints see the projected surface farther below the skyline.
     local limit=k=='mountain-island' and rise/math.max(range,fg.finish*.88) or .024
     local contact=marine and self.seaVisible and math.min(limit,rise/range) or 0
     shader:send('inlandContact',not marine and not self.seaVisible and fg.enabled and s.rootId:sub(1,3)=='EM_');shader:send('waterContact',contact>0);shader:send('seaSlope',contact)
    end
    shader:send('anchor',{x,-drop,z});g.draw(l.mesh)
    count=count+1
   end
  end
 end
 g.pop()
 self.info=table.concat(names,'+')..' '..count..' '..base
 return count
end
function H:release()
 if self.back then self.back:release();self.plane:release()end
 for _,h in pairs(self.cache or {})do h:clear()end
 self.cache=nil;self:clear();self.shader:release()
end
return H
