-- One authored revolution per depth. All dimensions in HGSS tiles.
-- Positions come from the cast after walk interpolation. The camera never
-- defines a ring's centre. Both eyes use the same physical scene.
local L={}
local cache,images={},{}
local active,previous
local function selectFrame(frame)
 if active==frame then return end
 if previous and previous~=frame then
  for _,layer in ipairs(cache[previous]) do layer.mesh:release() end
  cache[previous]=nil
  for _,spec in ipairs(previous.layers) do
   local used=false
   for _,other in ipairs(active.layers) do if other.path==spec.path then used=true end end
   if not used and images[spec.path] then
    images[spec.path]:release()
    images[spec.path]=nil
   end
  end
 end
 previous,active=active,frame
end
local shader,backdrop
local TAU=2*math.pi
local segments=256
function L.geometry(frame,layer,width,height)
 local out={}
 local function add(i,v)
  local a=TAU*(i%segments)/segments+layer.bearing
  local x=frame.x+math.sin(a)*layer.radius
  local z=frame.z-math.cos(a)*layer.radius
  local y=layer.bottom+(1-v)*TAU*layer.radius*(layer.finish-layer.top)/width
  out[#out+1]={16*x,16*y,16*z,i/segments,(layer.top+(layer.finish-layer.top)*v)/height}
 end
 for i=0,segments-1 do
  add(i,1) add(i,0) add(i+1,0)
  add(i,1) add(i+1,0) add(i+1,1)
 end
 return out
end
local function load(frame,g)
 local layers={}
 for i,spec in ipairs(frame.layers) do
  local texture=images[spec.path] or g.newImage(spec.path,{mipmaps=true})
  images[spec.path]=texture
  texture:setWrap("clamp","clamp")
  texture:setFilter("nearest","nearest",1)
  texture:setMipmapFilter("linear")
  local mesh=g.newMesh({{"VertexPosition","float",3},{"VertexTexCoord","float",2}},
      L.geometry(frame,spec,texture:getDimensions()),"triangles","static")
  mesh:setTexture(texture)
  layers[i]={mesh=mesh,range=spec.radius}
 end
 cache[frame]=layers
 return layers
end
local function program(g)
 return g.newShader(love.filesystem.read("lab/projection.glsl")..[[
 uniform vec3 center;
 uniform vec3 vrMid;
 uniform vec3 lwsMul;
 uniform vec3 lwsAdd;
 uniform vec3 fogHorizon;
 uniform vec3 fogZenith;
 uniform float fogFar;
 
 varying vec3 delta;
 #ifdef VERTEX
 vec4 position(mat4 m,vec4 p){
  vec3 localPoint=p.xyz-center;
  delta=localPoint-vrMid;
  vec4 clip=projectEye(m,localPoint);
  // Background pass. The field keeps its own clip range and depth buffer.
  clip.z=0.;
  return clip;
 }
 #endif
 #ifdef PIXEL
 vec4 effect(vec4 c,Image tex,vec2 uv,vec2 px){
  vec4 t=Texel(tex,uv);
  if(t.a<.02) discard;
  vec3 rgb=t.rgb*lwsMul+lwsAdd;
  if(fogFar>0.){
   float dist=max(length(delta),.01);
   float elevation=delta.y/dist;
   vec3 air=mix(fogHorizon,fogZenith,smoothstep(-.04,.85,elevation));
   // The host field fades completely by fogFar. Sample the same two-stage
   // curve at the atmospheric depth of the crest, rising to full haze
   // toward the horizon. Keep both world positions and fog settings intact.
   float depth=dist/13.;
   float crest=depth/(depth+49.);
   float u=mix(1.,crest,smoothstep(-.025,.125,elevation));
   u*=41./fogFar;
   float amount=.37*smoothstep(.33,.82,u)+.63*smoothstep(.71,1.,u);
   rgb=mix(rgb,air,amount);
  }
  return vec4(rgb,t.a);
 }
 #endif
 ]])
end
function L.draw(frame,view,x,y,z)
 if not frame then return end
 local g=love.graphics
 shader=shader or program(g)
 selectFrame(frame)
 local layers=cache[frame] or load(frame,g)
 if not backdrop or backdrop:getWidth()~=view.width or backdrop:getHeight()~=view.height then
  backdrop=g.newCanvas(view.width,view.height,{dpiscale=1})
 end
 g.push("all")
 g.setCanvas(backdrop)
 g.clear(0,0,0,0)

 g.origin()
 g.setDepthMode()
 g.setMeshCullMode("none")
 g.setBlendMode("alpha")
 g.setShader(shader)
 view.bind(shader)
 shader:send("center",{x,y,z})
 for _,s in ipairs(layers) do
  g.draw(s.mesh)
 end
 g.pop()
 g.push("all")
 g.origin()
 g.setShader()
 g.setDepthMode()
 g.setColor(1,1,1,1)
 g.setBlendMode("alpha","premultiplied")
 -- Switching off a transient depth target invalidates it. This is the last background draw before any field geometry.
 g.clear(false,0,1)
 g.draw(backdrop)
 g.pop()
 return backdrop
end
return L

