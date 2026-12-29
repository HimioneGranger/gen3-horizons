"""Run offline checks from any directory. LuaJIT is required."""
import csv
import json
from pathlib import Path
import re
import subprocess
import sys

root = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(root))
import package

def verify(value, message):
    if not value:
        raise ValueError(message)

art = json.loads((root / 'artwork.json').read_bytes())
for name, spec in art.items():
    data = (root / name).read_bytes()
    verify(package.digest(data) == spec['sha256'], name)
    verify(int.from_bytes(data[16:20], 'big') == spec['width'], name)
    verify(int.from_bytes(data[20:24], 'big') == spec['height'], name)
src = root / 'src/HoennHorizon.lua'
code = src.read_text()
verify(set(re.findall(r'"([a-z0-9-]+[.]png)"', code)) == {Path(n).name for n in art}, 'art references')
maps = json.loads((root / 'placements.json').read_bytes())
verify(len(maps) == 202, 'map count')
# Compare all fields of the packed Lua table without requiring a JSON library in the host.
line = next(s for s in code.splitlines() if s.startswith('local maps='))
rows = {k:json.loads('['+v+']') for k,v in re.findall(r'\["([^"]+)"\]=\{([^}]+)\}', line)}
verify(rows == maps, 'placement table mismatch')
for platform, spec in package.TARGETS.items():
    verify(len(spec) == (90 if platform=='quest' else 45), 'module count')
    for target, item in spec.items():
        if 'source' in item:
            verify(package.digest((root/item['source']).read_bytes()) == item['after'], target)
        else:
            for _, _, path in item['edits']:
                verify((root/path).is_file(), path)
        if platform=='quest' and target.startswith('mods/'):
            verify(item['after']==spec['quest-runtime/kanto-q85/'+target]['after'], target)
kanto = json.loads((root / 'kanto/placements.json').read_bytes())
verify(len(kanto['cards']) == 21, 'Kanto and Sevii card count')
for card in kanto['cards']:
    verify(package.digest((root / 'kanto' / card['asset']).read_bytes()) == card['sha256'], card['key'])
for platform, dependencies in json.loads((root/'requires.json').read_bytes()).items():
    for path, expected in dependencies.items():
        if path.endswith('.png'):
            verify(package.digest((root/'kanto'/Path(path).name).read_bytes()) == expected, path)
for game in ('firered', 'leafgreen', 'ruby', 'sapphire', 'emerald'):
    verify(game in json.loads((root/'gen3.json').read_bytes())['games'], game)
p = subprocess.run(['luajit','tests/geometry.lua',str(src),'tests/points.txt','-'],
                   cwd=root,check=True,capture_output=True,text=True)
edges = list(csv.DictReader(p.stdout.splitlines()))
verify(len(edges)==2866, 'edge coverage')
for e in edges:
    verify(int(e['common'])>0 and float(e['maxHorizontalStep'])<=1.0001, str(e))
changed = sum(int(e['onlyOne'])>0 for e in edges)
print(len(maps),'placements,',len(art),'textures,',len(edges),'border points,',changed,'layer changes')
print('Only checks shared horizontal anchors. Review imagery and host transitions separately.')

