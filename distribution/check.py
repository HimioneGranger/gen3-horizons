# Copyright (c) 2026 HimioneGranger. See ATTRIBUTION.md and LICENSE.
"""Offline preflight for the source kit. No host or game data required."""
from pathlib import Path, PurePosixPath
from io import BytesIO
import zipfile
import build

ROOT = Path(__file__).resolve().parent


def check(ok, reason):
    if not ok:
        raise ValueError(reason)


def rejects(fn):
    try:
        fn()
    except ValueError:
        return
    raise ValueError('Invalid input unexpectedly accepted')


def run():
    for name in ('README.md', 'ATTRIBUTION.md'):
        text = (ROOT / name).read_text(encoding='utf-8')
        check('Based on Gen 3 Horizons by HimioneGranger' in text, 'Missing project credit')
    license_bytes = (ROOT / 'LICENSE').read_bytes().replace(b'\r\n', b'\n')
    check(build.digest(license_bytes) ==
          '3972dc9744f6499f0f9b2dbf76696f2ae7ad8af9b23dde66d6af86c9dfb36986', 'GPL text changed')
    table = build.recipe()
    check(set(table) == {'pc', 'ios', 'quest'}, 'Missing platform')
    check(len({rec['after'] for rec in table.values()}) == 1, 'Module mismatch')
    for platform, rec in table.items():
        copies = 2 if platform == 'quest' else 1
        paths = rec['targets']
        deps = rec['requires']
        check(len(deps) == 89 * copies, 'Incomplete host profile')
        check(sum(n.endswith('.png') for n in deps) == 72 * copies, 'Texture count')
        check(len(set(paths)) == len(paths) == copies, 'Wrong number of renderer copies')
        for name in paths:
            path = PurePosixPath(name)
            check(path.name == 'HoennHorizon.lua' and not path.is_absolute()
                  and '..' not in path.parts and ':' not in name and '\\' not in name, 'Renderer path')
        rejects(lambda: build.verify(platform, lambda _: b'', '3890'))
        rejects(lambda: build.apply(b'unrecognized', rec))
        sample = {path: b'fixture' for path in paths}
        with zipfile.ZipFile(BytesIO(build.overlay(sample))) as z:
            check({p: z.read(p) for p in z.namelist()} == sample, 'Overlay round trip')
    cursor = 0
    for pos, cut, data in build.EDITS:
        check(cursor <= pos and pos + cut <= 44049 and data, 'Edit bounds')
        cursor = pos + cut
    check(len(build.EDITS) == 8 and sum(len(data) - cut for _, cut, data in build.EDITS) == 1702,
          'Projection change')
    print('PASS. License, credit, host fingerprints, projection layout and ZIP paths.')
    print('Use build.py with a local host to check the actual renderer.')


if __name__ == '__main__':
    run()
