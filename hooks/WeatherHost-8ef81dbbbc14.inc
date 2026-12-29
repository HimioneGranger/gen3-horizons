-- Per-eye horizon composite v1. Call immediately after the celestial/cloud pass,
-- before late precipitation. The depth buffer still owns all foreground objects.
function WeatherHost:compositeHorizonV1(horizon,scene,vp,eye,metres)
 return horizon:draw(scene,vp,eye,metres)
end
