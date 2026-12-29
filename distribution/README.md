# Gen 3 Horizons · RC3 source kit

Based on Gen 3 Horizons by HimioneGranger (https://github.com/HimioneGranger/gen3-horizons)

Use this kit to check an existing **Five Lab 3890** host or build the reviewed Mt. Pyre correction locally. It adjusts the proportions of distant rainforest trees on the Route 121 approach to Route 122 in Ruby, Sapphire and Emerald. The same host already provides FireRed and LeafGreen scenery. The builder checks Kanto and Sevii dependencies and leaves their files unchanged.

This kit requires an existing compatible host. A standalone FRLG Voxel Engine 0.9.1 download lacks the required Hoenn module. You cannot install this kit on a headset as an app. An integrated 3892 host already includes the change.

## Check compatibility first

Use Python 3.11 or newer. No additional Python packages or network access are required. Keep the files together and start in this directory. Replace the example filenames with paths to your own authorized host. Each command reads the archive without changing it.

```sh
python -B check.py
python -B build.py pc windows-3890.zip
python -B build.py ios host-3890.ipa
python -B build.py quest host-3890.apk
```

Choose the command for your platform. Both Windows profiles use `pc`. Mobile also accepts the matching internal game.love. For a combined source archive with 3892 dependencies, append `--host 3892`. The check reports an already integrated host or stops if a required file differs. A check without `--output` writes no overlay.

## Create a local overlay

```sh
python -B build.py pc windows-3890.zip --output horizons-local.zip
```

The output path must be new. The builder verifies 72 textures and 17 other dependencies per renderer root, applies eight edits to the matching local Lua file, and verifies the result before writing. Quest requires both renderer copies to match. The approved module SHA-256 is `7e85f9f5ee9c3548d1f2ee93a86dab6a811a0eee512401251182793db856ec19`.

For host maintainers, merge the generated paths at the game filesystem root before producing update hashes and signatures. Verify the selected renderer after packaging. Keep the unchanged original for rollback. Use **Regional Horizons** in the game profile. The builder leaves saves, settings, artwork, world fog, sea contact and reflections alone.

## Redistribution

Read [the attribution terms](ATTRIBUTION.md) and [GPLv3](LICENSE). The source kit is the distributable unit under the stated terms. Locally generated ZIPs contain pre-existing renderer code. Check the [engine license](https://github.com/HimioneGranger/FRLG-Voxel-Engine/blob/v0.9.1/LICENSE.txt) and the rights in your host before sharing those files.

Desktop testing covered both PC profiles, iOS and Quest archive layouts, including both Quest renderer roots. No headset acceptance is claimed.
