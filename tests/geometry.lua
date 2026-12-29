local maps,sets
local g={}
love={graphics=g,filesystem={newFileData=function()return {release=function()end}end}}
local function noop()end
setmetatable(g,{__index=function()return noop end})
local a,seen,waterContact,slope
function g.newShader()return {send=function(_,k,v)
 if k=='anchor' then a=v elseif k=='waterContact' then waterContact=v elseif k=='seaSlope' then slope=v end
end,release=noop}end
function g.newMesh()return {setTexture=function(self,t)self.name=t.name end,release=noop}end
function g.newImage()return {setFilter=noop,setWrap=noop,setMipmapFilter=noop,release=noop,getDimensions=function()return 2172,724 end,name=g.name}end
function g.draw(t)seen[t.name]=a end
local loadModule=arg[1]=='-' and assert(loadstring(io.read('*a'))) or assert(loadfile(arg[1]))
local H=loadModule({mod={read=function(_,n)g.name=n;return '' end}})
local h=H.new()
local function probe(k,x,y)
 seen={}
 local rs=k:sub(1,3)~='EM_'
 local scene={rootId=k,rootKey=k,queue={get=function()return {query={base=0}}end}}
 local v={scene=scene,rs=rs,fogFrame={enabled=true,start=29,finish=58,far=64},worldLighting={}}
 local count=h:draw(v,{}, {x,rs and 1.05 or .95,y},1.6)
 assert(count>0,k)
 return seen
end
for _,id in ipairs({'RU_BATTLE_TOWER_OUTSIDE','SA_BATTLE_TOWER_OUTSIDE','EM_BATTLE_FRONTIER_OUTSIDE_EAST','EM_BATTLE_FRONTIER_OUTSIDE_WEST'})do
 for _,pos in ipairs({{4.5,25.5},{14.5,27.5}})do
  local layers=probe(id,unpack(pos))
  local name='assets/hoenn-horizons/ocean-far-r1.png'
  local anchor=assert(layers[name],id)
  for key in pairs(layers)do assert(key==name,id..' unexpected '..key)end
  assert(anchor[1]==pos[1] and anchor[2]==0 and anchor[3]==pos[2],id)
  if id:sub(1,3)~='EM_' then
   assert(waterContact and math.abs(slope-.95/(29+.53*29))<1e-6,id..' contact')
  end
 end
end
local out=arg[3]=='-' and io.stdout or assert(io.open(arg[3],'w'))
out:write('from,to,x,y,u,v,common,onlyOne,maxHorizontalStep,maxVerticalStep\n')
for l in io.lines(arg[2])do
 local k,t,x,y,u,v=l:match('(%S+) (%S+) (%S+) (%S+) (%S+) (%S+)')
 x,y,u,v=tonumber(x)+.5,tonumber(y)+.5,tonumber(u)+.5,tonumber(v)+.5
 local p,q=probe(k,x,y),probe(t,u,v)
 local n,d,r,s=0,0,0,0
 for m,b in pairs(p)do
  local c=q[m]
  if c then
   n=n+1
   r=math.max(r,math.sqrt((b[1]-x-c[1]+u)^2+(b[3]-y-c[3]+v)^2))
   s=math.max(s,math.abs(b[2]-c[2]))
  else d=d+1 end
 end
 for m in pairs(q)do if not p[m] then d=d+1 end end
 out:write(table.concat({k,t,x,y,u,v,n,d,r,s},','),'\n')
end
if out~=io.stdout then out:close() end
h:release()

