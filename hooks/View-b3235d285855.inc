    local regional=V.mod.options:get('contextual_horizons')~=false
    if not regional and self.hoennHorizon then self.hoennHorizon:release();self.hoennHorizon=nil end
    if regional and self.outdoor and not opts.battle then
    local ex,ey,ez=weatherEyeX,weatherEyeY,weatherEyeZ
    if not self.hoennHorizon then self.hoennHorizon=V.require('clean/HoennHorizon').new() end
    local m=cam:metresPerCell()
    local haze={start=env.fog[1]/m,finish=env.fog[2]/m,far=env.fogFar/m,maximum=env.fog[3],enabled=env.fog[3]>0,center={env.camX,env.camZ},color=env.fogColor}
    local world={scene=self.scene,rs=true,fogFrame=haze,worldLighting=env.grade or {mul={1,1,1},add={0,0,0}}}
    calls=calls+self.hoennHorizon:composite(self.weatherHost,world,vp,{ex,ey,ez},m)
    end
