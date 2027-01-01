"""Verify the public HGSS files without a game, or check a local host in memory."""
import argparse
from io import BytesIO
from pathlib import Path
import subprocess
import sys
from zipfile import ZipFile

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'hgss'))
import integrate as hgss


def require(ok, what):
    if not ok:
        raise ValueError(what)


def check():
    p = hgss.PROFILE
    require(p['games'] == ['heartgold', 'soulsilver'], 'HGSS game coverage')
    data = hgss.payload()
    pngs = {name for name in data if name.endswith('.png')}
    require(len(pngs) == 55 and len(data) == 57, 'unexpected file count')
    require(len(set(p['files'].values())) == 57, 'duplicate file')
    require(set(p['previous']) == {f'lab/horizons/region{i}.png'
                                   for i in (10, 32, 47, 117, 147, 459, 460)}, 'pine set')
    for name in pngs:
        b = data[name]
        require(b[:8] == b'\x89PNG\r\n\x1a\n' and
                b[16:26] == bytes.fromhex('0000087c000001800806'), name)
        require(data['lab/horizon_frames.lua'].count(name.encode()) == 2, name)
    subprocess.run(['luajit', 'tests/hgss.lua'], cwd=ROOT, check=True)
    print('Verified both profiles, 55 unique panoramas and 111 map assignments.')


def verify(host, mounted):
    from contextlib import ExitStack
    with ExitStack() as stack:
        archives = [stack.enter_context(ZipFile(p)) for p in (host, mounted) if p]
        revision, delta = hgss.inspect(archives)
        print(revision, len(delta), 'changes')
        if delta:
            store = BytesIO()
            hgss.write_overlay(store, delta)
            extra = stack.enter_context(ZipFile(store))
            require(not hgss.inspect(archives + [extra])[1], 'not idempotent')
        files = hgss.payload()
        root = {k: next(a.read(k) for a in reversed(archives) if k in a.namelist())
                for k in hgss.PROFILE['hosts']['r5']}
        root.update(files)
        root.update(delta)
        for k in ('lab/horizons/region47.png', 'lab/eyes.lua', 'lab/landscape.lua'):
            broken = dict(root)
            broken[k] += b'?'
            try:
                hgss.changes(broken.__getitem__, broken)
            except ValueError:
                continue
            raise ValueError('Accepted unknown renderer data for ' + k)


if __name__ == '__main__':
    cli = argparse.ArgumentParser()
    cli.add_argument('--host', type=Path)
    cli.add_argument('--mounted', type=Path)
    args = cli.parse_args()
    check()
    if args.host:
        verify(args.host, args.mounted)
