  local surface=coast
  if not surface and env.rsProgram and env.water and
     ((view.channelContact and V.mod.options:get('contextual_horizons')~=false)
       or (env.water.level and math.abs(view.seaY-env.water.level)<.018)) then
    for _,r in ipairs(env.water.rows) do
      if r.ox==0 and r.oz==0 and not r.isBorder and env.water.active[r.instance] then
        surface={ring=r.instance,origin={0,0},motion={0,1,0,2},fog={0,0,0,0}}
        break
      end
    end
  end
  local shared=surface and ocean(env,surface,m)
  if shared and not coast then
    shared:send('heightRange',{view.seaY,1})
  end
  env.horizonSea=shared and 1 or 0
  local shader=shared or radialSea(env) or Shaders.get("OPAQUE")
