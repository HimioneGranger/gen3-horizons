# Route 121 and Mt. Pyre

Apply `pyre_forest.stage(edits, base.rootnames(platform))` to the combined RC3890 raw edits **before** finalizing mobile update pins. The only affected source is `lib/clean/HoennHorizon.lua`. Stage both Quest roots. No textures change.

The existing rainforest shells use a local projection near the Route 122 north shore. Height above the original datum is 51% of the previous height at the reported camera. In the vertex shader each large crown contracts toward its own trunk bearing. The per-vertex angle is computed once when loading those meshes. The mesh closes at north. The 220, 110 and 65 cell radii, eye, projected sea contact, fog integral, lighting and all terrain and water passes stay unchanged.

The correction uses the same Hoenn coordinates when the root changes. Its full strength is in x 220–264, z 94–140, feathering out over 20 cells. It applies only where the existing rainforest layer is active. Summit and cave views do not use this layer.

The original RC3890 module is the rollback. Its SHA-256 is `4a2849acf3717cc0033e7eddb652bccd1d9d1a7ca3d06609625810944ec7662d`. With that input the resulting module is `7e85f9f5ee9c3548d1f2ee93a86dab6a811a0eee512401251182793db856ec19`. Check the actual source again when merging later engine revisions. See `handoffs/gen3-horizons-pyre-3890/verify.py` and the local gallery for the RC3890 test.
