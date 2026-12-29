# Gen 3 Horizons 0.3.0-rc.3

A unified private candidate for FireRed, LeafGreen, Ruby, Sapphire and Emerald. Pick one ZIP for the host platform. Each contains only the changed renderer module, including both copies on Quest.

## What changed

At the Route 121 approach to Mt. Pyre, the rainforest crowns now sit below the summit. They taper back to their usual proportions over the surrounding 20 cells. All three Hoenn games use the same world coordinates across the Route 122 boundary. The approved textures, layer distances, camera, fog and reflection code stay unchanged.

The host retains Southern Island's wooded interior, the clear Sootopolis crater, the Route 126 ocean view, the rocky Pacifidlog shore, the Battle Frontier and Battle Tower sea views, and Kanto and Sevii's coastal treatment.

## Compatibility

Use the ZIPs with the matching **3890** source before generating update hashes or signatures. The **3892** combined source already includes this correction. If its module matches the [recipe](profiles/3890/recipe.json), skip the overlay. Keep the original host for rollback. See the [build guide](README.md) for the verification commands.

## Verification and limits

- Compared the two Windows hosts, iOS and both Quest renderer roots with the staged combined source. Each root retained 72 art hashes.
- Checked 202 active Hoenn entries, three intentional crater exclusions and nine returns to Route 126. All 2,866 modeled border rows matched the accepted reference. These rows check geometry, including 21 existing layer changes.
- The desktop regression samples the Route 121 and 122 shore, Route 123, Lilycove, Mt. Pyre, Fallarbor, Southern Island, Sootopolis, Route 126, the Kanto Route 21 corridor, Safari and Sevii. Camera obstruction and empty directions limit visual coverage. The tests do not certify every viewpoint.

**Private draft.** Before public distribution, clear the inherited artwork and renderer permissions in [NOTICE.md]. Validate the signed host on target hardware, including Quest stereo, memory and setting persistence. No signed game builds, saved games or QA captures are included.
