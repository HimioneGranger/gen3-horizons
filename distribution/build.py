# Copyright (c) 2026 HimioneGranger. See ATTRIBUTION.md and LICENSE.
"""Build a private 3890 compatibility overlay or verify an integrated 3892 host."""
import argparse
from collections import Counter
from contextlib import ExitStack
from hashlib import sha256
from pathlib import Path
import io
import json
import zipfile

from projection import EDITS


def digest(raw):
    return sha256(raw).hexdigest()


def recipe():
    raw = Path(__file__).with_name('inputs.json').read_bytes().replace(b'\r\n', b'\n')
    if digest(raw) != 'a41a534ba09b35d6ee749afa6aa123e6b11c7cd501f58fc46ca6bd460c41dcc3':
        raise ValueError('Input manifest changed. Obtain an intact copy of the builder.')
    return json.loads(raw)


def apply(source, rec):
    revision = digest(source)
    if revision == rec['after']:
        return source
    if revision != rec['before']:
        raise ValueError('Unrecognized horizon module. Use a matching host.')
    for offset, remove, insert in reversed(EDITS):
        source = source[:offset] + insert + source[offset + remove:]
    if digest(source) != rec['after']:
        raise ValueError('The generated module does not match the reviewed revision.')
    return source


def verify(platform, read, host):
    rec = recipe()[platform]
    for path, value in rec['requires'].items():
        expected = value[host] if isinstance(value, dict) else value
        if digest(read(path)) != expected:
            raise ValueError('Incompatible asset or renderer dependency: ' + path)
    files = {path: read(path) for path in rec['targets']}
    if len(set(files.values())) != 1:
        raise ValueError('Quest renderer copies disagree. Restore the matching host first.')
    reviewed = {path: apply(src, rec) for path, src in files.items()}
    if reviewed == files:
        return None
    if host == '3892':
        raise ValueError('The combined host is missing the reviewed forest integration.')
    return reviewed


def validate_names(archive):
    if any(n != 1 for n in Counter(archive.namelist()).values()):
        raise ValueError('Duplicate archive member')


def inspect_host(platform, archive, host):
    inner = {'quest': 'assets/game.love', 'ios': 'Payload/gen1recomp++.app/game.love'}
    with ExitStack() as ctx:
        z = ctx.enter_context(zipfile.ZipFile(archive))
        validate_names(z)
        nested = inner.get(platform)
        if nested and nested in z.namelist():
            z = ctx.enter_context(zipfile.ZipFile(io.BytesIO(z.read(nested))))
            validate_names(z)
        return verify(platform, z.read, host)


def overlay(files):
    buffer = io.BytesIO()
    with zipfile.ZipFile(buffer, 'w') as z:
        for name in sorted(files):
            z.writestr(zipfile.ZipInfo(name), files[name], zipfile.ZIP_DEFLATED, compresslevel=9)
    with zipfile.ZipFile(buffer) as z:
        if z.namelist() != sorted(files) or any(z.read(k) != v for k, v in files.items()):
            raise ValueError('Overlay verification failed')
    return buffer.getvalue()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('platform', choices=['pc', 'ios', 'quest'])
    parser.add_argument('archive', type=Path)
    parser.add_argument('--host', choices=['3890', '3892'], default='3890')
    parser.add_argument('--output', type=Path, help='New local ZIP. Omit to check only.')
    args = parser.parse_args()
    try:
        files = inspect_host(args.platform, args.archive, args.host)
        if files is None:
            print('Already integrated. No overlay needed.')
            return
        payload = overlay(files)
        print('Verified local overlay SHA-256', digest(payload))
        if args.output:
            if args.output.suffix.lower() != '.zip':
                raise ValueError('Choose a new .zip output.')
            with args.output.open('xb') as out:
                out.write(payload)
            print('Created', args.output)
        else:
            print('Check only. No files written.')
    except (OSError, ValueError, KeyError, zipfile.BadZipFile, RuntimeError) as exc:
        parser.exit(1, f'Build stopped: {exc}\n')


if __name__ == '__main__':
    main()
