if id==family..'BATTLE_TOWER_OUTSIDE' then
        -- 3857 renders the 29-column native map in a padded 30-cell scene.
        -- Extend its water material only for a verified level sea and ring.
        local island,ring
        for _,r in ipairs(scene.visible) do
          if r.key==id and not r.isBorder and (r.w==30 or r.w==29) and r.h==30
              and r.ox==0 and r.oz==0 then island=r end
          if r.key==id..'#border' and r.isBorder and r.ox==-12 and r.oz==-12 then ring=r end
        end
        local function level(r,y)
          local f=r and r.rsField
          return y and f and f.map and r.pair=='general__dewford' and r.water
            and r.water.seaMid==368 and r.water.seaPx and f.lo and f.hi
            and math.abs(f.lo-y)<.001 and math.abs(f.hi-y)<.001
        end
        if level(island,view.seaY) and level(ring,view.seaY)
            and ring.w==island.w+24 and ring.h==island.h+24 then
          view.rsStrait={ring=ring,origin={0,0},motion={0,1,0,2},fog={0,0,0,0},
                         tower=true,west=id,east=id,border=ring.key}
        end
        return
      end

