# Sootopolis City

The crater rim encloses the city in Emerald, Ruby and Sapphire. Skip distant scenery inside the crater. Keep the city rows in the map table because the separate water pass uses them. A zero scenery count here is expected. Route 126 keeps its ocean horizon.

For a combined 3888c stage, apply the profile to all selected roots after collecting the source edits and before calculating mobile update hashes.

```python
import runpy
profile = runpy.run_path(str(repo / "profiles/3888/caldera.py"))
edits = profile["stage"](edits, base.rootnames(platform))
```

Use the unmodified 3888c source stage to roll back. The local verification and reference implementation are in `handoffs/gen3-horizons-caldera-3888` in the parent workspace. The profile does not patch installed games.
