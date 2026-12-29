# Six Island sea contact

This is a development patch for the FireRed and LeafGreen renderer in the Five Lab 3894 source tree. The RC3 source kit and the 3890 overlays do not include it.

## Apply in the host build

Run this step from the repository root after assembling the host's raw edits and before calculating update identities, signatures or archives.

```python
import runpy

outcast = runpy.run_path("profiles/3894/outcast.py")
edits = outcast["stage"](edits, platform)
```

`edits` maps host paths to source bytes. Choose `tester`, `private-pc`, `ios` or `quest`. The step checks the two renderer inputs against the reviewed hashes. On Quest it requires both the fallback and active `quest-runtime/kanto-q85` copies. A mismatch or second application stops the patch. For rollback, rebuild from the original host edits without this step.

## What changed

At Outcast Island the ocean sector test could leave open sky behind the water when turning southeast. The native background ocean now continues beneath the scene as it does on Green Path.

On the two Six Island horizon layers, the last solid shoreline samples are at rows 630 and 618 of the 724-row textures. The existing renderer now takes its surface height from the successfully drawn ocean and uses those rows for contact. Its distant reflection reaches full strength at 116 metres here. Other regions keep the 210 metre curve. The near water, island artwork, placement, fog and camera stay unchanged.

## Desktop review

The reference camera is on Outcast Island at tile (14, 60) with a level view, eye height 1.55 and fog 14–62. Check the [southern ridge](../../docs/images/sevii-outcast.png) and the [western woodland](../../docs/images/sevii-west.png). Both games also completed round trips on all four connected Six Island map boundaries. The terrain strip on the western side of the Green Path entrance remains visible in the engine. These tests cover the desktop replay. Headset appearance remains unverified.
