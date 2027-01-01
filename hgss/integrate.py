"""Check an HGSS host or write only the required build-time changes."""
import argparse
from collections import Counter
from contextlib import ExitStack
from hashlib import sha256
import json
from pathlib import Path
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED

from hooks import port, hooks

ROOT = Path(__file__).resolve().parent
PROFILE = json.loads((ROOT / 'profile.json').read_bytes())


def digest(data):
    return sha256(data).hexdigest()


def payload():
    files = {}
    for name, expected in PROFILE['files'].items():
        data = (ROOT / name).read_bytes()
        if digest(data) != expected:
            raise ValueError('Release file changed: ' + name)
        files[name] = data
    return files


def changes(read, names):
    """read(name) returns bytes from the active root. names lists mounted members."""
    names = set(names)
    sources = PROFILE['hosts']
    observed = {k: digest(read(k)) for k in sources['r5']}
    host = next((label for label, expected in sources.items() if observed == expected), None)
    if host is None:
        raise ValueError('Unrecognized renderer hooks or projection. Check the host revision.')
    files = payload()
    if host == 'r5':
        if names.intersection(files):
            raise ValueError('Clean integration requires a host without scenery files.')
        patched = port({name: read(name) for name in hooks})
        for name, data in patched.items():
            if digest(data) != sources['r5+horizons'][name]:
                raise ValueError('Unexpected hook result: ' + name)
        return host, {**files, **patched}

    delta = {}
    for name, data in files.items():
        if name not in names:
            raise ValueError('Missing integrated member: ' + name)
        current = read(name)
        if current == data:
            continue
        if digest(current) != PROFILE['previous'].get(name):
            raise ValueError('Unknown local revision: ' + name)
        delta[name] = data
    return host, delta


def inspect(archives):
    entries = {}
    wanted = set(PROFILE['files']) | set(PROFILE['hosts']['r5'])
    for archive in archives:
        for name, count in Counter(archive.namelist()).items():
            if name in wanted:
                if count != 1:
                    raise ValueError('Duplicate host member: ' + name)
                entries[name] = archive
    return changes(lambda name: entries[name].read(name), entries)


def write_overlay(target, delta):
    with ZipFile(target, 'x') as out:
        for name, data in sorted(delta.items()):
            entry = ZipInfo(name)
            entry.compress_type = ZIP_DEFLATED
            out.writestr(entry, data)
    with ZipFile(target) as out:
        if out.namelist() != sorted(delta) or any(out.read(k) != v for k, v in delta.items()):
            raise ValueError('Overlay readback failed')


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument('host', type=Path, help='Original compatible host archive')
    cli.add_argument('--mounted', type=Path, help='Additional higher-priority host layer')
    cli.add_argument('--output', type=Path, help='New overlay ZIP. Omit for a read-only check.')
    args = cli.parse_args()
    with ExitStack() as stack:
        archives = [stack.enter_context(ZipFile(p)) for p in (args.host, args.mounted) if p]
        host, delta = inspect(archives)
        print(f'{host} / HeartGold and SoulSilver / {len(delta)} changed files')
        if not delta:
            print('Already current. No output written.')
        elif args.output:
            write_overlay(args.output, delta)
            updated = stack.enter_context(ZipFile(args.output))
            if inspect(archives + [updated])[1]:
                raise ValueError('Overlay did not converge')
            print('Verified', args.output)


if __name__ == '__main__':
    main()
