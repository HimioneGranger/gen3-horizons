 local draws=water and not opts.battle and Water.openSea(self,env) or 0
 skyCalls=skyCalls+draws
 local regional=V.mod.options:get('contextual_horizons')~=false
 if not regional and self.horizon then self.horizon:release();self.horizon=nil end
 if regional and self.sky.active and not self.diveColor and not opts.battle then
  if not self.horizon then self.horizon=Horizon.new() end
  if draws>0 then
   self.horizon.seaVisible=true
  else
   skyCalls=skyCalls+self.horizon:water(self,vp,skyEye)
  end
 end
 -- Composite translucent edge geometry against the actual landscape.
 env.earlyLandscape=self.sky.active and self.horizon and not self.diveColor and not opts.battle and
  self.scene.rootId:sub(1,3)=='EM_' and self.fogFrame.enabled and self.scene.rootId~='EM_SKY_PILLAR_OUTSIDE'
 if env.earlyLandscape then
  skyCalls=skyCalls+self.sky:celestial(vp,view,skyEye,cam:metresPerCell(),pt)
 if self.sky.active and self.horizon and not self.diveColor and not opts.battle then
  skyCalls=skyCalls+self.horizon:composite(self.sky.weatherHost,self,vp,skyEye,cam:metresPerCell())
 end

 end
