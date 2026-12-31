![Gen 3 Horizons](docs/images/gen3-horizons.png)

**Gen 3 Horizons** adds distant scenery to **FireRed, LeafGreen, Ruby, Sapphire and Emerald**. Look across the grasslands of Kanto, out to sea in the Sevii Islands, or down into the valleys of Hoenn. As you walk, nearby treetops shift faster than distant ridges, giving the landscape depth.

**Public release candidate · 0.3.0-rc.3** &nbsp; · &nbsp; [Setup](#setup) &nbsp; · &nbsp; [Release notes](RELEASE.md) &nbsp; · &nbsp; [Source kit](distribution/README.md)

**Planned support** · HeartGold and SoulSilver (HGSS) are planned for a future update. This release includes no HGSS code, artwork or profiles.

## At eye level · Renderer 3894

These desktop previews use the [Six Island shoreline update](profiles/3894/README.md) with the existing scenery, scale and fog. Select any view to open its full 960 × 640 frame.

| **Safari Zone Center · FireRed** | **Outcast Island · LeafGreen** |
| :--- | :--- |
| [![Grass and acacias frame a path through the Kanto Safari Zone.](docs/images/kanto-safari.png)](docs/images/kanto-safari.png) | [![A rocky reef leads southeast toward a distant ridge on Six Island.](docs/images/sevii-outcast.png)](docs/images/sevii-outcast.png) |
| **Route 121 · Sapphire** | **Mt. Pyre summit · Emerald** |
| [![Looking south-southwest from Route 121 across the rocks and reflections at the foot of Mt. Pyre.](docs/images/hoenn-route121.png)](docs/images/hoenn-route121.png) | [![Looking south between the summit terraces toward the forested valley.](docs/images/hoenn-summit.png)](docs/images/hoenn-summit.png) |
| **Route 121 channel · Ruby** | **Outcast Island west · LeafGreen** |
| [![Looking west along the channel between the mountain and the wooded north bank.](docs/images/hoenn-pyre.png)](docs/images/hoenn-pyre.png) | [![A forested slope meets the sea beyond the western reef.](docs/images/sevii-west.png)](docs/images/sevii-west.png) |

From Route 121, look across the water to see the terraced slopes of Mt. Pyre. Turn west and the channel opens up between the mountain and the forest. On Six Island, the southern ridge sits much farther offshore than the trees to the west.

## Setup

Turn on **Regional Horizons** (`contextual_horizons`) in your host's game profile. The renderer picks the scenery for your location automatically.

- **Combined build 3892** already includes the Mt. Pyre update. No additional patch is needed.
- **Five Lab 3890** users can [check compatibility and build the patch](distribution/README.md) from an existing host. The update applies to Ruby, Sapphire and Emerald. FireRed and LeafGreen keep their existing scenery.

The Six Island fix shown above is a development preview. The RC3 source kit covers Mt. Pyre only.

The standalone FRLG Voxel Engine 0.9.1 lacks the required Hoenn module. The overlay ZIPs are build inputs and cannot be installed directly on a headset.

<details>
<summary><strong>Developer guide · Build, verify and roll back</strong></summary>

### Choose a host

| Input | Profile | Output |
| --- | --- | --- |
| Clean 3890 Windows game ZIP, iOS IPA or Quest APK | Default | One build-time overlay per platform |
| Combined 3892 source with matching water changes | `--host 3892` | Same module, accepted unchanged if already present |
| Earlier 3871 or 3836 host | `--host 3871` or `--host 3836` | Historical integration only |

Each platform uses one ZIP for all five games. The host supplies the artwork, lighting, water and renderer. The 3890 overlay carries only the Mt. Pyre update.

### Build from the original host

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

### Integrate and roll back

1. Merge the exact paths in the matching ZIP at the game filesystem root before generating host asset hashes, update manifests and signatures. Keep the Quest fallback and active `quest-runtime/kanto-q85` trees in sync.
2. Rebuild with the host tools and verify both the selected renderer and its signature. Check the loaded module against the recipe's output hash. For the approved forest projection see [Mt. Pyre](profiles/3890/README.md).
3. Restore the original host or rebuild from the untouched baseline to roll back. Keep saves and settings separate.

The older root manifests, local artwork and `src/HoennHorizon.lua` support the 3836 builder. Use the profile selector for newer hosts. Never copy the legacy renderer over a current build.

</details>

## Credits and license

Based on Gen 3 Horizons by HimioneGranger (https://github.com/HimioneGranger/gen3-horizons)

Based on the Pokemon Gen 1 Recompilation Project by BOIS CLUB GAMES, LLC (https://github.com/bryanthaboi/gen1recomp).

See [GPLv3](LICENSE) and [attribution](ATTRIBUTION.md). The GPLv3 grant with attribution covers HimioneGranger’s original Horizons code, renderer integration, artwork and documentation to the extent owned by HimioneGranger. Third-party code, game assets and screenshots retain their respective rights. The [source kit](distribution/README.md) is a smaller, code-only option. See [distribution notes](NOTICE.md).
