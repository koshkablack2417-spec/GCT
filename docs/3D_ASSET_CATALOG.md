# GRAND COAST — 3D Asset Catalog

This commit adds a reusable procedural 3D blockout kit for Godot 4.

## Characters
- Konstantin, Miroslava, Yashin and Lucy scene variants.
- Shared human-proportion blockout generator with editable outfit, skin and hair colors.
- Current characters are unrigged placeholders; no final likeness, face topology or animation skeleton is included yet.

## Vehicles
- GCT coupe (existing first vehicle blockout).
- GCT sport sedan.
- GCT Terra SUV.
- Existing procedural car generator creates original body, cabin, roof, bumpers, grille, lamps, tires and alloy discs.
- Vehicle scenes use the current prototype vehicle controller.

## Environment
- Modular Mediterranean building.
- CEIP Syalis-inspired stepped campus reconstruction with exterior wings, yard, and placeholder floor zones for comedor, library, gym and 4ºA/4ºB classrooms.
- Palm tree.
- Street lamp, bench, school desk and cafeteria table props.

## Reusable scenes
- `scenes/characters/*_blockout.tscn`
- `scenes/vehicles/gct_coupe.tscn`
- `scenes/vehicles/gct_sport_sedan.tscn`
- `scenes/vehicles/gct_terra_suv.tscn`
- `scenes/environment/syalis_school_blockout.tscn`
- `scenes/environment/mediterranean_building.tscn`
- `scenes/environment/palm_tree.tscn`
- `scenes/environment/school_desk.tscn`
- `scenes/environment/street_lamp.tscn`
- `scenes/environment/bench.tscn`
- `scenes/environment/cafeteria_table.tscn`

## Current fidelity and limitations
These are procedural greybox / early art-blockout assets. They are not final photorealistic assets and do not yet include authored high-poly meshes, UV maps, PBR texture sets, facial rigs, animation skeletons, detailed vehicle interiors, suspension simulation, damage states, collision optimization, or LODs. Godot editor/runtime validation has not been performed in this environment.

The school layout is an original gameplay reconstruction based on the general stepped-site concept; it is not a measured architectural duplicate of CEIP Syalis.

## Next production steps
1. Open each scene in Godot 4 and validate rendering and script execution.
2. Replace primitive body parts and vehicle geometry with Blender-authored meshes and UVs.
3. Add PBR albedo, normal, roughness, metallic and ambient-occlusion textures.
4. Rig characters with Skeleton3D, AnimationPlayer and AnimationTree.
5. Build vehicle interiors, steering, suspension, wheel rotation and damage states.
6. Expand the school into individually navigable rooms with doors, furniture, lights and navigation meshes.
7. Add LODs, occlusion culling, light baking and performance budgets for target hardware.
