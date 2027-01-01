# HeartGold and SoulSilver

HGSS uses the host's first-person renderer. Both games share 55 panoramas across 111 outdoor map IDs, including Johto, Kanto and bonus areas. Each image carries two separate strips. The nearer trees move faster across your view than the distant hills as you walk. Connected maps use the same center and radii, so crossing a route boundary keeps the ridges in place.

[![Layered forest and distant hills in Viridian Forest](../docs/images/hgss/viridian.png)](../docs/images/hgss/viridian.png)

## Playing

Open an outdoor area in a compatible HGSS first-person build. The renderer selects the scenery when the sky is active. Look north across the pond by Blackthorn Gym or west from Viridian Forest. In open water some directions intentionally show only sky and sea. The host controls the fog distance, time of day and weather.

The Windows HGSS Main Wooble r3 build includes all seven revised pine panoramas. If you have that build, there is nothing to merge. This repository supplies source and scenery. You need a compatible host and your own game data.

## Checking an existing host

Use Python 3.11 or later. Run from the repository root and supply your own archive paths. With no output argument the tool only reads the files.

```sh
python -B hgss/integrate.py host.love
python -B hgss/integrate.py host.love --mounted kit.zip
```

Use the second form for a host that loads a separate kit above its base archive. A later layer wins for paths that appear in both. The tool compares the active projection, four renderer modules and scenery with [known fingerprints](profile.json). An unrecognized host or a partially patched file stops the check.

| Host | Expected result |
| --- | --- |
| Seven Curve r5, clean | Add 55 panoramas, two Lua modules and changes to four existing host modules |
| Hybrid 08 r6 or Vivid 250 r10 | Update up to seven PNGs, depending on which ones are already current |
| Vivid 250 r10 with the Wooble r3 kit mounted | Zero changes |

## Building an overlay

Host maintainers can add `--output` to the matching check. Choose a new file name. An up-to-date host produces no file.

```sh
python -B hgss/integrate.py host.love --output horizons-hgss.zip
```

Merge the returned paths into the active game filesystem before the host generates its asset index or signs the build. Preserve the `lab/` prefix. The builder checks that applying the output a second time would make zero changes. Keep your original host and all original mounted layers for rollback. A locally generated overlay can contain host code, so keep it with your own build inputs.

## How it works

- [Map assignments](lab/horizon_frames.lua) give each connected landscape a world center, a bearing, two radii and two vertical ranges. Unassigned maps return to the host background.
- [The renderer](lab/landscape.lua) projects each strip separately for each eye. It reads the host sky colors, weather tint and fog range. It draws the landscape before field geometry.
- [Host integration](hooks.py) connects the outdoor scene, eye shader bindings and field and forest haze. It leaves terrain, movement, water and camera settings to the host.
- [The generator](source/generate.js) builds circular voxel landscapes from [regional profiles](source/design.json) and [palette and raster tools](source/voxel.js). To regenerate the art, run `node hgss/source/generate.js new-atlases` with Node.js 24 and a new output directory. Prebuilt PNGs are included.

## Verification

```sh
python -B tests/hgss.py
python -B tests/hgss.py --host host.love
python -B tests/hgss.py --host host.love --mounted kit.zip
```

The first check needs LuaJIT and no game files. It checks the image hashes, both strips, ring closure and shared map assignments. The host checks exercise the changes in memory and reject modified inputs. Eye-level desktop comparisons used 41 m fog and level pitch in both games. Nearby terrain and trees can obscure parts of the horizon. The checks cover sampled views and crossings. Headset stereo, frame pacing and mobile builds need separate testing.

[Return to the gallery](../README.md) · [Attribution](../ATTRIBUTION.md) · [GPLv3](../LICENSE)
