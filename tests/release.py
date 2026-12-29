"""Check the 3871 recipes offline and optionally verify three locally built ZIPs."""
import argparse
import csv
import json
from pathlib import Path, PurePosixPath
import re
import subprocess
import sys
import zipfile

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
import package


def require(condition, label):
    if not condition:
        raise ValueError(label)


def safe(name):
    path = PurePosixPath(name)
    require(path.as_posix() == name and not path.is_absolute() and '..' not in path.parts
            and '\\' not in name and ':' not in name, name)
    return path


def check_recipe(platform, recipe):
    targets, deps = recipe['files'], recipe['requires']
    copies = 2 if platform == 'quest' else 1
    require(len(targets) == 10 * copies and len(deps) == 76 * copies, platform)
    require(not targets.keys() & deps.keys(), 'conflicting inputs')
    require(sum('/hoenn-horizons/' in p and p.endswith('.png') for p in deps) == 56 * copies, 'Hoenn art')
    shores = [item for p, item in targets.items() if p.endswith('/stilt-town-middle-r8.png')]
    require(len(shores) == copies, 'Southern shoreline coverage')
    original = (ROOT / 'art/stilt-town-middle-r8.png').read_bytes()
    for shore in shores:
        art = (ROOT / safe(shore['source'])).read_bytes()
        require(shore['before'] == package.digest(original), 'Unexpected original shoreline')
        require(art[:24] == original[:24] and art != original, 'Check new shoreline size and content')
    for name, sha in deps.items():
        safe(name)
        require(re.fullmatch('[0-9a-f]{64}', sha), name)
    for name, item in targets.items():
        safe(name)
        if 'source' in item:
            require(package.digest((ROOT / safe(item['source'])).read_bytes()) == item['after'], name)
        else:
            previous = 0
            for start, stop, fragment in item['edits']:
                require(previous <= start <= stop, name)
                previous = stop
                path = ROOT / safe(fragment)
                require(package.digest(path.read_bytes())[:12] == path.stem.split('-')[-1], fragment)
        if name.endswith('/HoennHorizon.lua'):
            require(sorted(item['ocean']) == [
                'EM_BATTLE_FRONTIER_OUTSIDE_EAST', 'EM_BATTLE_FRONTIER_OUTSIDE_WEST',
                'RU_BATTLE_TOWER_OUTSIDE', 'SA_BATTLE_TOWER_OUTSIDE'], name)
    if platform == 'quest':
        for table in (targets, deps):
            primary = {k: v for k, v in table.items() if k.startswith('mods/')}
            require(len(primary) * 2 == len(table), 'Quest coverage')
            for path, value in primary.items():
                require(table['quest-runtime/kanto-q85/' + path] == value, path)


def geometry(code):
    lines = code.decode().splitlines()
    maps = next(line for line in lines if line.startswith('local maps='))
    require(len(re.findall(r'\["[^"]+"\]=\{', maps)) == 202, 'placement count')
    command = ['luajit', 'tests/geometry.lua', '-', 'tests/points.txt', '-']
    result = subprocess.run(command, cwd=ROOT, input=code, stdout=subprocess.PIPE, check=True)
    rows = list(csv.DictReader(result.stdout.decode().splitlines()))
    require(len(rows) == 2866, 'edge coverage')
    for row in rows:
        require(int(row['common']) > 0 and float(row['maxHorizontalStep']) <= 1.0001, str(row))
    frontier = [r for r in rows if 'BATTLE_FRONTIER' in r['from']]
    require(len(frontier) == 42 and all(r['onlyOne'] == '0' for r in frontier), 'Frontier join')
    return sum(int(row['onlyOne']) > 0 for row in rows)


def check_archives(folder, recipes):
    checksums = {name: sha for sha, name in
                 (line.split() for line in (ROOT / 'SHA256SUMS').read_text().splitlines())}
    tested = {}
    for platform, recipe in recipes.items():
        path = folder / ('gen3-horizons-3871-' + platform + '.zip')
        require(package.digest(path.read_bytes()) == checksums[path.name], path)
        with zipfile.ZipFile(path) as z:
            require(sorted(z.namelist()) == sorted(recipe['files']), path)
            for name, item in recipe['files'].items():
                data = z.read(name)
                require(package.digest(data) == item['after'], name)
                if name.endswith('.lua'):
                    subprocess.run(['luajit', '-e', 'assert(loadstring(io.read("*a")))'],
                                   input=data, check=True)
                if name.endswith('/HoennHorizon.lua') and item['after'] not in tested:
                    tested[item['after']] = geometry(data)
    print('Three archives verified. Hoenn layer changes per unique renderer', list(tested.values()))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--archives', type=Path)
    args = parser.parse_args()
    recipes = json.loads((ROOT / 'profiles/3871/recipe.json').read_bytes())
    require(set(recipes) == {'pc', 'ios', 'quest'}, 'platforms')
    for key, spec in recipes.items():
        check_recipe(key, spec)
    print('3871 recipes verified for PC, iOS and both Quest trees')
    if args.archives:
        check_archives(args.archives, recipes)
