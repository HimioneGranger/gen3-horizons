 if self.sky.active and self.horizon and not self.diveColor and not opts.battle then
  calls=calls+self.horizon:composite(self.sky.weatherHost,self,vp,skyEye,cam:metresPerCell())
 end

 end
