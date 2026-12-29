# Distribution review

## What to share

Use only the source kit from the isolated `source/rc3` branch for a source release. Its seven files include the [attribution term](distribution/ATTRIBUTION.md), the unmodified [GPLv3 text](distribution/LICENSE), the guide, two Python modules, a compatibility manifest and an offline check. The original code and documentation are GPLv3-only with attribution under section 7(b). No extra publication approval condition applies to those GPL-covered files.

Keep this development repository private. A branch in a private repository does not have separate public visibility. For a public launch use a clean destination containing only the reviewed kit. [GitHub attaches source archives](https://docs.github.com/en/repositories/releasing-projects-on-github/about-releases) from the tagged revision. Never tag this mixed development history as the source release.

## Material outside the kit

| Material | Scope |
| --- | --- |
| Existing PC, iOS and Quest overlay ZIPs | Contain the complete patched Hoenn module, including inherited placement and rendering content. Kept as private regression fixtures. |
| Texture library | 49 tracked images across the art, Kanto and legacy profile folders. The kit carries only paths and integrity hashes for the host assets. No texture license is granted. |
| Earlier 3836 and 3871 integrations | The legacy source, hooks, shaders and table changes stay in the development tree. |
| FRLG Voxel Engine | The 3890 tester's [interim terms](notices/FRLG-ENGINE-BETA-LICENSE.txt) match [the 0.9.1 license](https://github.com/HimioneGranger/FRLG-Voxel-Engine/blob/v0.9.1/LICENSE.txt) after line-ending normalization. Preserve its notices and [other component credits](https://github.com/HimioneGranger/FRLG-Voxel-Engine/blob/v0.9.1/THIRD_PARTY_NOTICES.md). The Horizons grant does not relicense the engine. |
| Gen1Recomp, launcher, game content, LÖVE, OpenXR and other mods | External inputs. No host, launcher, ROM, save, game image, extracted data or signing material belongs in the source kit. |

## Host maintainer notes

The 3890 tester identifies Gen1Recomp 0.4.20 and includes an MIT notice for an earlier source blob. The [upstream v0.4.20 license](https://github.com/bryanthaboi/gen1recomp/blob/v0.4.20/LICENSE.MD) contains GPLv3 terms, required credit and a separate proprietary launcher exclusion. Resolve the actual source revision and any separate permissions before redistributing any combined host. The Horizons source kit supplies none of that host code.

Generation metadata and local build records establish provenance for the scenery, including the Pacifidlog shore composites. They do not establish every input right. Keep original metadata with the art. A separate art release would require its own review.
