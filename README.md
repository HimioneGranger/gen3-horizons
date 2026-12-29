# Gen 3 Horizons

Based on Gen 3 Horizons by HimioneGranger (https://github.com/HimioneGranger/gen3-horizons)

Original Horizons code and documentation use [GPLv3 with attribution](ATTRIBUTION.md). For the standalone patch builder use the [source kit](distribution/README.md). This private development tree also holds material outside that grant.

One renderer extension covers **FireRed, LeafGreen, Ruby, Sapphire and Emerald**. Turn on **Regional Horizons** (`contextual_horizons`) in the host game profile. The renderer selects Kanto, Sevii or Hoenn automatically. The same setting controls the layered scenery across the five games.

**Private preview · 0.3.0-rc.3** · [Release notes](RELEASE.md) · [Distribution status](NOTICE.md)

## Choose a host

| Input | Profile | Output |
| --- | --- | --- |
| Clean 3890 Windows game ZIP, iOS IPA or Quest APK | Default | One build-time overlay per platform |
| Combined 3892 source with matching water changes | `--host 3892` | Same module, accepted unchanged if already present |
| Earlier 3871 or 3836 host | `--host 3871` or `--host 3836` | Historical integration only |

The host supplies the existing artwork, lighting, water and game renderer. The 3890 overlays carry only the Mt. Pyre update. A host with the matching 3892 integration already has it. The ZIPs cannot run independently or be sideloaded as applications. Each platform uses one ZIP for all five games.

## Build from the original host

Use Python 3.11 or newer and LuaJIT. Run these commands from the repository root. Substitute the paths to the matching original inputs. Start with an empty output directory.

```sh
python -B tests/check.py
python -B tests/release.py
python -B tests/unified.py
python -B distribution/check.py
mkdir dist
python -B package.py pc clean-windows-3890.zip dist/gen3-horizons-3890-pc.zip
python -B package.py ios clean-3890.ipa dist/gen3-horizons-3890-ios.zip
python -B package.py quest clean-3890.apk dist/gen3-horizons-3890-quest.zip
python -B tests/unified.py --archives dist
```

Windows accepts the tester or private host. Mobile also accepts the matching internal `game.love`. The [current recipe](profiles/3890/recipe.json) verifies 72 textures and 17 other dependencies per renderer root. A mismatched asset, unsupported renderer, duplicate archive path or existing output file stops the build. Keep the clean host intact. Do not stack older overlays.

The offline checks need no game files. The archive check verifies exact ZIP digests from [SHA256SUMS](SHA256SUMS), module paths, payload hashes, caldera behavior and border geometry. ZIP compression differences can change archive hashes across toolchains. Investigate mismatches before distributing a build.

## Integrate and roll back

1. Merge the exact paths in the matching ZIP at the game filesystem root before generating host asset hashes, update manifests and signatures. Keep the Quest fallback and active `quest-runtime/kanto-q85` trees in sync.
2. Rebuild with the host tools and verify both the selected renderer and its signature. Check the loaded module against the recipe's output hash. For the approved forest projection see [Mt. Pyre](profiles/3890/README.md).
3. Restore the original host or rebuild from the untouched baseline to roll back. Keep saves and settings separate.

The older root manifests, local artwork and `src/HoennHorizon.lua` support the 3836 builder. Use the profile selector for newer hosts. Never copy the legacy renderer over a current build.
