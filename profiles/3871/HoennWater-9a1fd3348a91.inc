 local height,depth,near=d.cycleWater52 or d.y,{},{}
-- Border cells surround an intentionally empty rectangle. The depth
 -- brush needs the real island there or it paints shoals on all four edges.
 local towerKey=rec.instance and rec.instance.key
 if rec.isBorder and (towerKey=='RU_BATTLE_TOWER_OUTSIDE#border' or towerKey=='SA_BATTLE_TOWER_OUTSIDE#border')
    and rec.ox==-12 and rec.oz==-12 and h==54 and (w==54 or w==53) then
  for _,r in ipairs(visible)do
   if r.instance and r.instance.key and r.instance.key..'#border'==towerKey and not r.isBorder and r.ox==0 and r.oz==0
      and r.w+24==w and r.h+24==h and r.blueWater and r.blueWater.y
      and abs(d.lo-r.blueWater.lo)<.001 and abs(d.hi-r.blueWater.hi)<.001 then
    local combined={}
    for k,y in pairs(height)do combined[k]=y end
    for j=0,r.h-1 do for i=0,r.w-1 do
     combined[(j+12)*w+i+12]=r.blueWater.y[j*r.w+i]
    end end
    height=combined
    break
   end
  end
 end

