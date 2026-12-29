   if view.sea and view.sea.rsStrait and view.sea.rsStrait.tower then
    -- Render and sample the same guard band. Keep sprite projection intact.
    local wide=s.towerVP or {}
    for j=1,16 do wide[j]=j<=8 and m[j]*.90 or m[j] end
    s.towerVP=wide;s.reflected=wide
   end
   scenery(s,g,view,s.reflected,eye)
