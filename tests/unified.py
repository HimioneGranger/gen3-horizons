"""Run portable RC3 tests. Add --archives DIR to validate the three built overlays."""
import argparse
import json
from pathlib import Path
import re
import runpy
import subprocess
import zipfile

from release import ROOT, package, require, safe

PROFILE = ROOT / 'profiles/3890'
forest = runpy.run_path(str(PROFILE / 'pyre_forest.py'))


def geometry(code):
    fixture = (ROOT / 'tests/geometry.lua').read_text()
    offset = fixture.index('for _,id in ipairs')
    caldera = (ROOT / 'tests/caldera.lua').read_text()
    driver = "arg={'-','tests/points.txt','-'}\n" + fixture[:offset] + caldera + '\n' + fixture[offset:]
    result = subprocess.run(['luajit', '-e', driver], input=code, cwd=ROOT,
                            stdout=subprocess.PIPE, check=True, timeout=45)
    lines = result.stdout.splitlines()
    require(len(lines) == 2867, 'border count')
    # The accepted RC2 anchor rows, normalized to LF on all platforms.
    require(package.digest(b'\n'.join(lines) + b'\n') ==
            'a3a5285c5de9477fcfb74ded868ecb7643bc38a92ed00d1f7fa6cd4b7b343898', 'anchor drift')


def projection():
    script = forest['PROFILE'] + forest['CANOPY'] + b"""
local function near(a,b) assert(math.abs(a-b)<1e-8) end
for _,p in ipairs{{259.5,99.5,.51},{259.5,100.5,.51},{220,94,.51},{264,140,.51},
                  {210,100,.755},{274,100,.755},{240,84,.755},{240,150,.755},
                  {200,100,1},{284,140,1},{240,74,1},{240,160,1}} do
 near(pyreForestScale(p[1],p[2]),p[3])
end
assert(#crowns[1]+#crowns[2]==13)
for i=1,3 do
 near(crownBearing(i,0),0)
 near(crownBearing(i,1),0)
 for _,c in ipairs(crowns[i] or {}) do near(crownBearing(i,c[1]/2172),0) end
 for _,scale in ipairs{.51,1} do
  local prev=0
  for j=1,256 do
   local u=j/256
   local theta=u*math.pi*2
   local angle=theta+crownBearing(i,u)*(1-scale)
   assert(angle>prev)
   if i==3 or scale==1 then near(angle,theta) end
   prev=angle
  end
  near(prev,math.pi*2)
 end
end
"""
    subprocess.run(['luajit', '-'], input=script, check=True)
    fixture = b"""#ifdef VERTEX
 vec4 position
world=p.xyz+anchor;
function H:load(f)
  local mesh=love.graphics.newMesh(fmt,v,'strip','static')
function H:draw(view,vp,eye,m)
 local count=0
 for i=1,3 do
    local a=list[k]"""
    apply = forest['apply']
    patched = apply(fixture)
    require(patched == apply(patched) and patched.count(forest['CANOPY']) == 1, 'second application')
    for invalid in (fixture[:-1], patched.replace(b"shader:send('forestScale'", b'broken')):
        try:
            apply(invalid)
        except ValueError:
            continue
        raise AssertionError('partial patch accepted')


def verify(platform, recipe, previous, folder, hashes):
    targets, deps = recipe['targets'], recipe['requires']
    copies = 2 if platform == 'quest' else 1
    require(len(set(targets)) == len(targets) == copies, platform)
    require(len(deps) == 89 * copies and set(targets).isdisjoint(deps), 'dependencies')
    for path in targets:
        require(safe(path).name == 'HoennHorizon.lua' and path in previous['files'], path)
    expected = dict(previous['requires'])
    expected.update({p: item['after'] for p, item in previous['files'].items()})
    art = lambda data: {p: v for p, v in data.items() if p.endswith('.png')}
    require(art(deps) == art(expected) and len(art(deps)) == 72 * copies, 'artwork drift')
    for name, value in deps.items():
        safe(name)
        if isinstance(value, dict):
            require(set(value) == {'3890', '3892'}, name)
            values = value.values()
        else:
            values = [value]
        require(all(re.fullmatch('[a-f0-9]{64}', v) for v in values), name)
    for host in ('3890', '3892'):
        try:
            package.compose(platform, lambda path: b'unknown', host)
        except ValueError as err:
            require('dependency' in str(err), err)
        else:
            raise AssertionError('unknown input accepted')
    name = f'gen3-horizons-3890-{platform}.zip'
    require(name in hashes, name)
    if folder:
        archive = folder / name
        require(package.digest(archive.read_bytes()) == hashes[name], name)
        with zipfile.ZipFile(archive) as z:
            require(sorted(z.namelist()) == sorted(targets), name)
            for path in targets:
                code = z.read(path)
                require(package.digest(code) == recipe['after'], path)
                require(forest['apply'](code) == code and forest['PROFILE'] in code, path)
                geometry(code)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--archives', type=Path)
    args = parser.parse_args()
    projection()
    current = json.loads((PROFILE / 'recipe.json').read_bytes())
    old = json.loads((ROOT / 'profiles/3871/recipe.json').read_bytes())
    hashes = {name: sha for sha, name in
              (line.split() for line in (ROOT / 'SHA256SUMS').read_text().splitlines())}
    require(set(current) == {'pc', 'ios', 'quest'} and package.DEFAULT_HOST == '3890', 'hosts')
    require(len({v['after'] for v in current.values()}) == 1, 'mobile parity')
    for platform, recipe in current.items():
        verify(platform, recipe, old[platform], args.archives, hashes)
    print('PASS unified profile, 13 crowns, 1536 intervals, 72 art pins per root')
    if args.archives:
        print('PASS three archives, both Quest roots and 2866 geometry samples per module')
