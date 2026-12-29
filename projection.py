# Copyright (c) 2026 HimioneGranger. See ATTRIBUTION.md and LICENSE.
"""Byte ranges in the hash-verified 3890 Lua input. Offsets refer to the unmodified file."""

EDITS = (
    (17860, 0, b""" uniform highp float forestScale;
 attribute float CrownBearing;
"""),
    (17909, 19, b"""highp vec3 projected=p.xyz;
    if(forestScale<1.){
     highp float a=CrownBearing*(1.-forestScale);
     projected.xz=mat2(cos(a),sin(a),-sin(a),cos(a))*p.xz;
     projected.y*=forestScale;
    }
    world=projected+anchor;"""),
    (22404, 0, b"""-- Angular projection about fixed trunk bearings on the existing shells.
-- Pixel coordinates in the 2172-wide source. No shift at the 0/360 closure.
local crowns={
 {{70,30,62},{388,19,43},{505,61,91},{600,15,34},{722,31,61},
  {1122,23,32},{1237,10,30},{1321,31,52},{1589,61,94},{1708,20,45},{2083,17,42}},
 {{1070,115,194},{1300,37,88}}
}
local function crownBearing(i,u)
 if i==3 then return 0 end
 for _,c in ipairs(crowns[i]) do
  local d=u*2172-c[1]
  local v=math.abs(d)
  if v<c[3] then
   local a=math.min(v,c[2])*(c[3]-math.max(v,c[2]))/(c[3]-c[2])
   return (d<0 and a or -a)*2*math.pi/2172
  end
 end
 return 0
end
"""),
    (24598, 0, b"""  local layout=fmt
  if f=='rainforest' then
   layout={fmt[1],fmt[2],{'CrownBearing','float',1}}
   for j,p in ipairs(v)do p[6]=crownBearing(i,math.floor((j-1)/2)/256) end
  end
"""),
    (24633, 3, b"""layout"""),
    (38560, 0, b"""-- World XY in the connected Route 111 frame. The Route 122 shoreline
-- begins at (220,100). No scene key or facing change at the crossing.
local function pyreForestScale(gx,gz)
 local x=math.max(220-gx,0,gx-264)
 local z=math.max(94-gz,0,gz-140)
 if x>=20 or z>=20 then return 1 end
 x=x/20;z=z/20
 return 1-.49*(1-x*x*(3-2*x))*(1-z*z*(3-2*z))
end
"""),
    (41378, 0, b""" local relief=list.rainforest and pyreForestScale(gx,gz) or 1
 local activeScale=1
 shader:send('forestScale',1)
"""),
    (41657, 0, b"""    local targetScale=k=='rainforest' and relief or 1
    if targetScale~=activeScale then shader:send('forestScale',targetScale);activeScale=targetScale end
"""),
)
