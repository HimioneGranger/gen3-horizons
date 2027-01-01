# Distribution review

## Public repository

The GPLv3 grant with attribution covers HimioneGranger’s original Horizons code, renderer integration, artwork and documentation to the extent owned by HimioneGranger. Third-party code, game assets and screenshots retain their respective rights. The [source kit](distribution/README.md) is a smaller, code-only option. Full host builds and internal overlay packages remain separate.

## Material outside the kit

| Material | Scope |
| --- | --- |
| Existing PC, iOS and Quest overlay ZIPs | Contain the complete patched Hoenn module, including inherited placement and rendering content. Kept as private regression fixtures. |
| HGSS | 55 original generated panoramas, their generator, the layer renderer, placement table and integration tools. Six desktop screenshots illustrate gameplay. The HGSS host, stock renderer modules, game data and locally patched overlays stay separate. |
| Gen 3 texture library | 49 tracked images across the art, Kanto and legacy profile folders. The kit carries only paths and integrity hashes for the host assets. See ATTRIBUTION.md for the scope of the artwork grant. |
| Earlier 3836 and 3871 integrations | The legacy source, hooks, shaders and table changes stay in the development tree. |
| FRLG Voxel Engine | The 3890 tester's [interim terms](notices/FRLG-ENGINE-BETA-LICENSE.txt) match [the 0.9.1 license](https://github.com/HimioneGranger/FRLG-Voxel-Engine/blob/v0.9.1/LICENSE.txt) after line-ending normalization. Preserve its notices and [other component credits](https://github.com/HimioneGranger/FRLG-Voxel-Engine/blob/v0.9.1/THIRD_PARTY_NOTICES.md). The Horizons grant does not relicense the engine. |
| Gen1Recomp, launcher, game content, LÖVE, OpenXR and other mods | External inputs. No host, launcher, ROM, save, game image, extracted data or signing material belongs in the source kit. |

## Host maintainer notes

The 3890 tester identifies Gen1Recomp 0.4.20 and includes an MIT notice for an earlier source blob. The [upstream v0.4.20 license](https://github.com/bryanthaboi/gen1recomp/blob/v0.4.20/LICENSE.MD) contains GPLv3 terms, required credit and a separate proprietary launcher exclusion. Resolve the actual source revision and any separate permissions before redistributing any combined host. The Horizons source kit supplies none of that host code.

Generation metadata and local build records establish provenance for the scenery, including the Pacifidlog shore composites. They do not establish every input right. Keep original metadata with the art. Preserve third-party notices.
