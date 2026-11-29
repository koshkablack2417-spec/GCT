# GRAND COAST — 3D Asset Catalog

This commit adds a first procedural 3D blockout kit for Godot 4.

## Included reusable scenes
- Four character scene variants: Konstantin, Miroslava, Yashin, Lucy.
- Original modular Mediterranean building.
- CEIP Syalis-inspired school campus reconstruction with stepped wings and placeholder room zones.
- Mediterranean palm tree.
- Existing GCT coupe procedural vehicle scene remains the first vehicle blockout.

## Current fidelity
These are procedural greybox / early art-blockout assets. They are not final photorealistic assets and do not yet include authored high-poly meshes, UV maps, PBR texture sets, facial rigs, animation skeletons, detailed vehicle interiors, collision optimization, or LODs.

## Suggested next production steps
1. Open each scene in Godot 4 and validate rendering and script execution.
2. Replace primitive body parts with Blender-authored meshes and UVs.
3. Add PBR albedo, normal, roughness, metallic and ambient-occlusion textures.
4. Rig characters with Skeleton3D, AnimationPlayer and AnimationTree.
5. Build vehicle interiors, steering, suspension, wheel rotation and damage states.
6. Expand the school into individually navigable rooms with doors, furniture, lights and navigation meshes.
7. Add LODs, occlusion culling, light baking and performance budgets for target hardware.

The school layout is an original gameplay reconstruction based on the general stepped-site concept; it is not a measured architectural duplicate.
