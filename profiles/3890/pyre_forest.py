"""Local rainforest relief in the Route 121 / Route 122 basin. Stage before mobile pins."""
MODULE = "lib/clean/HoennHorizon.lua"
PROFILE = b"""-- World XY in the connected Route 111 frame. The Route 122 shoreline
-- begins at (220,100). No scene key or facing change at the crossing.
local function pyreForestScale(gx,gz)
 local x=math.max(220-gx,0,gx-264)
 local z=math.max(94-gz,0,gz-140)
 if x>=20 or z>=20 then return 1 end
 x=x/20;z=z/20
 return 1-.49*(1-x*x*(3-2*x))*(1-z*z*(3-2*z))
end
"""
CANOPY = b"""-- Angular projection about fixed trunk bearings on the existing shells.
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
"""
def apply(src):
    if b'local function pyreForestScale(' in src:
        if b"shader:send('forestScale'" not in src:
            raise ValueError('Partial Pyre stage')
        return src
    def sub(old, new):
        nonlocal src
        if src.count(old)!=1:
            raise ValueError(old)
        src=src.replace(old,new)
    sub(b'function H:draw(view,vp,eye,m)', PROFILE+b'function H:draw(view,vp,eye,m)')
    sub(b'#ifdef VERTEX\n vec4 position', b'#ifdef VERTEX\n uniform highp float forestScale;\n attribute float CrownBearing;\n vec4 position')
    sub(b'world=p.xyz+anchor;',b"""highp vec3 projected=p.xyz;
    if(forestScale<1.){
     highp float a=CrownBearing*(1.-forestScale);
     projected.xz=mat2(cos(a),sin(a),-sin(a),cos(a))*p.xz;
     projected.y*=forestScale;
    }
    world=projected+anchor;""")
    sub(b'function H:load(f)',CANOPY+b'function H:load(f)')
    sub(b"  local mesh=love.graphics.newMesh(fmt,v,'strip','static')",b"""  local layout=fmt
  if f=='rainforest' then
   layout={fmt[1],fmt[2],{'CrownBearing','float',1}}
   for j,p in ipairs(v)do p[6]=crownBearing(i,math.floor((j-1)/2)/256) end
  end
  local mesh=love.graphics.newMesh(layout,v,'strip','static')""")
    sub(b' local count=0\n for i=1,3 do',b""" local count=0
 local relief=list.rainforest and pyreForestScale(gx,gz) or 1
 local activeScale=1
 shader:send('forestScale',1)
 for i=1,3 do""")
    sub(b'    local a=list[k]',b"""    local targetScale=k=='rainforest' and relief or 1
    if targetScale~=activeScale then shader:send('forestScale',targetScale);activeScale=targetScale end
    local a=list[k]""")
    return src
def stage(edits, roots):
    result=dict(edits)
    for root in roots:
        key=root+MODULE
        result[key]=apply(edits[key])
    return result
