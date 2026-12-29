"""Add Six Island to the host's existing shore contact and reflection support."""
import hashlib

KEY = 'mods/FRLG_VOXEL/lib/render/'
SEA = KEY + 'Sea.lua'
HORIZONS = KEY + 'Horizons.lua'

# Exact uninstrumented host inputs. The Quest bundle combines the desktop
# horizon source with the mobile sea implementation in both renderer roots.
DESKTOP = {
    HORIZONS: '48334f64bfb170983a040316bee3d6fdd0d82bb628e9a501118eff1d16cf861a',
    SEA: 'b7586e7ddd7a04c2d6535848fc8fb74e063b19b515f72b7a102666390cebc22b',
}
MOBILE = {
    HORIZONS: '017c3f7aed74b3441e028889357f69111eb76191c08fcb67fc543ffb407aa301',
    SEA: 'e5a8548edb51b860baa9277d50034af063f833216af2dd5e0fc96b5009c2dc7c',
}


def _replace(data, original, updated):
    if data.count(original) != 1 or updated in data:
        raise ValueError('Incompatible or already patched Six Island renderer')
    return data.replace(original, updated)


def _apply(key, data):
    if key == SEA:
        # Expose the actual surface only after a successful native sea draw.
        data = _replace(
            data,
            b"or map=='FR_CINNABAR_ISLAND') then",
            b"or map=='FR_CINNABAR_ISLAND' or coast.key=='six-woodland') then",
        )
        # Match Green Path where the sector test misses open water on turns.
        return _replace(
            data,
            b'FR_SIX_ISLAND_GREEN_PATH=true,',
            b'FR_SIX_ISLAND_GREEN_PATH=true,FR_SIX_ISLAND_OUTCAST_ISLAND=true,',
        )
    if key != HORIZONS:
        raise ValueError(key)

    # Last stable shore samples on the two 724-row sheets. The host uses the
    # center of each texel and leaves fully transparent sea columns open.
    data = _replace(
        data,
        b'eastern=656.5,coastal=591.5}',
        b"eastern=656.5,coastal=591.5,['six-upland']=630.5,['six-woodland']=618.5}",
    )
    # Reuse the return pass for the closer west shore. Preserve the original
    # lower limit of 82 metres and the 210 metre curve outside Six Island.
    data = _replace(
        data,
        b'strength=.86*smoothstep(82.,210.,dist);',
        b'strength=.86*smoothstep(82.,u_return>1.5 ? 116. : 210.,dist);',
    )
    return _replace(
        data,
        b"sendOne('u_return',1)",
        b"sendOne('u_return',regions[mapId]=='FR_SIX_ISLAND' and 2 or 1)",
    )


def stage(edits, platform):
    """Return a fresh source dictionary before the host finalizes update pins."""
    expected = {'tester': DESKTOP, 'private-pc': DESKTOP, 'ios': MOBILE,
                'quest': {HORIZONS: DESKTOP[HORIZONS], SEA: MOBILE[SEA]}}[platform]
    roots = ('', 'quest-runtime/kanto-q85/') if platform == 'quest' else ('',)
    result = edits.copy()
    for root in roots:
        for key, digest in expected.items():
            path = root + key
            if hashlib.sha256(edits[path]).hexdigest() != digest:
                raise ValueError('Unrecognized or already patched host file ' + path)
            result[path] = _apply(key, edits[path])
    return result
