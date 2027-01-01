-- Run in the repository root. Exercise the shipped geometry without a game.
local scenery = dofile('hgss/lab/landscape.lua')
local frames = dofile('hgss/lab/horizon_frames.lua')
local names, count, unique = {}, 0, 0
for id, f in pairs(frames) do
  count = count + 1
  assert(type(id) == 'number' and #f.layers == 2)
  local far, near = f.layers[1], f.layers[2]
  assert(far.path == near.path and far.radius > near.radius and near.radius > 0)
  assert(far.finish <= near.top)
  if names[far.path] then
    assert(names[far.path] == f)
  else
    names[far.path] = f
    unique = unique + 1
    for _, layer in ipairs(f.layers) do
      assert(0 <= layer.top and layer.top < layer.finish and layer.finish <= 384)
      local v = scenery.geometry(f, layer, 2172, 384)
      assert(#v == 256 * 6)
      for i = 1, 3 do
        assert(v[1][i] == v[#v][i] and v[2][i] == v[#v-1][i])
      end
      assert(v[1][4] == 0 and v[#v][4] == 1)
    end
  end
end
assert(count == 111 and unique == 55)
for _, pair in ipairs({{10,50},{27,50},{32,90},{47,48},{47,89},{39,40},{96,487}}) do
  assert(frames[pair[1]] and frames[pair[1]] == frames[pair[2]])
end
assert(frames[459] ~= frames[460])
print(count, unique)
