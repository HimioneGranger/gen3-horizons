# Gen 3 Horizons 1.0.0

Based on Gen 3 Horizons by HimioneGranger (https://github.com/HimioneGranger/gen3-horizons)

**The first stable source release adds HeartGold and SoulSilver** alongside FireRed, LeafGreen, Ruby, Sapphire and Emerald.

[Eye-level gallery](README.md) · [HGSS setup](hgss/README.md) · [Gen 3 setup](README.md#setup)

## New in HGSS

- Explore Johto, Kanto and bonus areas with 55 panoramas and two world-anchored layers per landscape.
- Seven revised panoramas give pine trees stepped, irregular crowns around Blackthorn, Ilex Forest, Viridian and Mt. Silver. The tree update preserves the fog settings and the distance of each layer.
- The HGSS host checker can update an existing compatible build or prepare the integration from a matching clean host. The Windows Wooble r3 kit already includes the seven updates.

## What we checked

Both games loaded all seven updated panoramas in the Windows host. We compared 141 matching pairs of desktop captures per game across the Blackthorn and follow-up passes at 41 m fog. Walking tests crossed the Blackthorn and Route 45 boundary, Routes 45 and 46, Viridian City and Routes 2 and 22, and Mt. Silver and Route 28 in both directions. Some trees and walls obscure the view. Headset and mobile verification remain separate.

Download the source archive for the scenery, renderer modules and build tools. The archive contains no game, host executable, save or signed headset installer. See [attribution](ATTRIBUTION.md) and [distribution notes](NOTICE.md).

## Gen 3 integration history

The following notes describe the existing five-game integration and the older build-specific overlays. HGSS uses its own [profile](hgss/profile.json).

## Internal integration packages

Keep these full-module ZIPs in private testing. The separate [source kit](distribution/README.md) reproduces the local change from an authorized input without shipping the original renderer. See [attribution](ATTRIBUTION.md).

Internal build instructions for the unified candidate for FireRed, LeafGreen, Ruby, Sapphire and Emerald. Pick one ZIP for the host platform. Each contains only the changed renderer module, including both copies on Quest.

### Mt. Pyre

At the Route 121 approach to Mt. Pyre, the rainforest crowns now sit below the summit. They taper back to their usual proportions over the surrounding 20 cells. All three Hoenn games use the same world coordinates across the Route 122 boundary. The approved textures, layer distances, camera, fog and reflection code stay unchanged.

The host retains Southern Island's wooded interior, the clear Sootopolis crater, the Route 126 ocean view, the rocky Pacifidlog shore, the Battle Frontier and Battle Tower sea views, and Kanto and Sevii's coastal treatment.

### Gen 3 compatibility

Use the ZIPs with the matching **3890** source before generating update hashes or signatures. The **3892** combined source already includes this correction. If its module matches the [recipe](profiles/3890/recipe.json), skip the overlay. Keep the original host for rollback. See the [build guide](README.md) for the verification commands.

### Gen 3 verification and limits

- Compared the two Windows hosts, iOS and both Quest renderer roots with the staged combined source. Each root retained 72 art hashes.
- Checked 202 active Hoenn entries, three intentional crater exclusions and nine returns to Route 126. All 2,866 modeled border rows matched the accepted reference. These rows check geometry, including 21 existing layer changes.
- The desktop regression samples the Route 121 and 122 shore, Route 123, Lilycove, Mt. Pyre, Fallarbor, Southern Island, Sootopolis, Route 126, the Kanto Route 21 corridor, Safari and Sevii. Camera obstruction and empty directions limit visual coverage. The tests do not certify every viewpoint.

The four local 3890 input profiles reproduced the same three reviewed overlays with the source kit. The 3892 stage recognized the integrated module. Read [distribution notes](NOTICE.md) before sharing. Signed host checks for Quest stereo, memory and setting persistence remain separate. The release includes selected screenshots. Signed game builds and saves stay separate.
