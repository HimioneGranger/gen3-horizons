"""Build a private, version-pinned Gen 3 Horizons renderer overlay."""
import io
from contextlib import ExitStack
from pathlib import Path
from hashlib import sha256
import argparse
import json
import runpy
import zipfile

ROOT = Path(__file__).resolve().parent
TARGETS = json.loads((ROOT / 'manifest.json').read_bytes())
DEFAULT_HOST = str(json.loads((ROOT / 'gen3.json').read_bytes())['defaultBuild'])
HOSTS = ('3892', '3890', '3871', '3836')


def digest(data):
    return sha256(data).hexdigest()


def current_profile(platform, read, host):
    """Generate only the reviewed forest change. The host already supplies both regions."""
    directory = ROOT / 'profiles/3890'
    recipe = json.loads((directory / 'recipe.json').read_bytes())[platform]
    apply = runpy.run_path(str(directory / 'pyre_forest.py'))['apply']
    for path, expected in recipe['requires'].items():
        if isinstance(expected, dict):
            expected = expected[host]
        if digest(read(path)) != expected:
            raise ValueError('Incompatible host dependency: ' + path)
    result = {}
    for path in recipe['targets']:
        original = read(path)
        revision = digest(original)
        if revision == recipe['before']:
            data = apply(original)
        elif revision == recipe['after']:
            data = original
        else:
            raise ValueError('Unreviewed horizon module: ' + path)
        if digest(data) != recipe['after']:
            raise ValueError('Forest profile output mismatch: ' + path)
        result[path] = data
    if platform == 'quest' and len(set(result.values())) != 1:
        raise ValueError('Quest module copies do not match')
    return result


def compose(platform, read, host=DEFAULT_HOST):
    if host in ('3890', '3892'):
        return current_profile(platform, read, host)
    result = {}
    if host == '3871':
        recipe = json.loads((ROOT / 'profiles/3871/recipe.json').read_bytes())[platform]
        requires, files = recipe['requires'], recipe['files']
    elif host == '3836':
        requires = json.loads((ROOT / 'requires.json').read_bytes())[platform]
        files = TARGETS[platform]
    else:
        raise ValueError('Unsupported host ' + host)
    for name, expected in requires.items():
        if digest(read(name)) != expected:
            raise ValueError('Incompatible renderer or art: ' + name)
    for path, item in files.items():
        if 'source' in item and 'before' not in item:
            try:
                read(path)
            except KeyError:
                pass
            else:
                raise ValueError('Already present in input: ' + path)
            data = (ROOT / item['source']).read_bytes()
        else:
            data = read(path)
            if digest(data) != item['before']:
                raise ValueError('Renderer version mismatch: ' + path)
            if 'source' in item:
                data = (ROOT / item['source']).read_bytes()
            for key in item.get('ocean', []):
                marker = ('["' + key + '"]={"frontier"').encode()
                if data.count(marker) != 1:
                    raise ValueError('Unexpected placement for ' + key)
                data = data.replace(marker, marker.replace(b'frontier', b'ocean'))
            lines = data.splitlines(keepends=True)
            for start, stop, fragment in reversed(item.get('edits', [])):
                lines[start:stop] = [(ROOT / fragment).read_bytes()]
            data = b''.join(lines)
        if digest(data) != item['after']:
            raise ValueError('Output did not match the reviewed file: ' + path)
        result[path] = data
    return result


def build(platform, baseline, destination, host=DEFAULT_HOST):
    # Read the selected host in memory. Never write back into an app or its game archive.
    nested = {'ios': 'Payload/gen1recomp++.app/game.love', 'quest': 'assets/game.love'}
    with ExitStack() as stack:
        z = stack.enter_context(zipfile.ZipFile(baseline))
        if len(z.namelist()) != len(set(z.namelist())):
            raise ValueError('Duplicate paths in input')
        if platform in nested and nested[platform] in z.namelist():
            z = stack.enter_context(zipfile.ZipFile(io.BytesIO(z.read(nested[platform]))))
            if len(z.namelist()) != len(set(z.namelist())):
                raise ValueError('Duplicate paths in game archive')
        files = compose(platform, z.read, host)
    with zipfile.ZipFile(destination, 'x', zipfile.ZIP_DEFLATED, compresslevel=9) as z:
        for path, data in sorted(files.items()):
            z.writestr(zipfile.ZipInfo(path), data, zipfile.ZIP_DEFLATED, compresslevel=9)
    with zipfile.ZipFile(destination) as z:
        if files != {path: z.read(path) for path in z.namelist()}:
            raise ValueError('Archive readback failed')
    return digest(Path(destination).read_bytes())


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('platform', choices=sorted(TARGETS))
    parser.add_argument('baseline', type=Path)
    parser.add_argument('output', type=Path)
    parser.add_argument('--host', choices=HOSTS, default=DEFAULT_HOST)
    args = parser.parse_args()
    print(build(args.platform, args.baseline, args.output, args.host), args.output)
