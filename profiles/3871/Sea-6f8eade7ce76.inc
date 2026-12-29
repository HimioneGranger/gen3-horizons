  local matrix=env.vp
  if water and water.tower and shader==env.rsProgram then
    -- Only the continuation fan lies behind the panorama. Keep its x,y,w,
    -- water height, lighting, UV and fog. All real geometry wins depth.
    local back=water.back or {}
    for n=1,16 do back[n]=n>=9 and n<=12 and matrix[n+4]*.999997 or matrix[n] end
    matrix=back;water.back=back
  end
  Shaders.send(shader, "u_mvp", "row", matrix)
