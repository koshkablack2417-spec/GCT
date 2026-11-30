# GRAND COAST — Production Roadmap

## Production target
Create an original, grounded third-person open-world game for PC first, with Costa del Sol-inspired geography and a modular architecture. The target is a polished, stable vertical slice before any attempt to scale the map. Console release is a separate later production track.

## Milestone 0 — repository foundation
- [x] Godot 4 project configuration and starter scene.
- [x] Basic player controller and save-data prototype.
- [x] Design, world, characters, mission and 3D asset documentation.
- [x] First procedural blockout assets: four character variants, vehicle variants, school/building/environment props.
- [ ] Import and run the complete project in Godot 4.
- [ ] Add automated project validation and asset naming rules.
- [ ] Resolve remaining input-map conflicts and verify controller mappings on real hardware.
- [x] Add an in-game Options overlay with map schematic, settings page and basic input rebinding (runtime validation pending).

## Milestone 1 — playable vertical slice (first release-quality target)
- One compact, recognizable Los Pacos street block.
- One fully controllable character with third-person camera.
- One original vehicle with enter/exit, throttle, brake, reverse, steering, handbrake and camera.
- Seven catalogue-driven drivable vehicle prototypes are now wired into the first blockout; runtime validation remains pending.
- One home interior, one street, one small shop and one mission destination.
- One complete opening mission, objective tracker, map marker and mission completion.
- Save/load with at least three slots and safe handling of corrupt/older saves.
- Stable frame pacing on a defined PC target.

## Milestone 2 — character and interaction
- Skeleton3D character rigs, locomotion state machine and AnimationTree.
- Idle, walk, jog, sprint, turn, stop, interact, enter/exit vehicle.
- Interaction raycasts, prompts, dialogue and NPC relationship flags.
- Character switching with unlock conditions and safe spawn positions.
- CoastChat and phone UI navigation.

## Milestone 3 — world foundation
- Height-aware terrain and road network.
- Modular road, sidewalk, curb, crossing and junction meshes.
- Building kits with doors, windows, collision and interior streaming.
- Street furniture, vegetation, signs, streetlights and road markings.
- World map, minimap, GPS routing and destination markers.
- Traffic and pedestrian navigation with bounded population budgets.

## Milestone 4 — core locations
- Los Pacos residential zone and Konstantin/Miroslava home.
- Miramar-inspired mall, with original store interiors and parking.
- CEIP Syalis-inspired school campus and classroom/dining/library/sports spaces.
- Garage, barber, clothing shop, café, beach, harbor and city-center blocks.
- Málaga expansion only after the first district is stable.

## Milestone 5 — life simulation
- Clock, calendar, day/night, weather and ambient sound.
- NPC schedules and location-specific routines.
- Phone: CoastChat, contacts, maps, camera, garage, missions, music and settings.
- Family state, child age stages, care routines and home interactions.
- School timetable, school arrival/pick-up and parent missions.
- Save migration for family and calendar state.

## Milestone 6 — campaign and systemic gameplay
- 50-mission story campaign in chapters.
- Unlock Yashin and Lucy through original story missions.
- Side activities, collectibles, shops and rewards.
- Five-level fictional wanted/attention system with non-graphic game AI.
- Police response and pursuit behavior as fictional gameplay systems.
- Mission replay and post-campaign free roam.

## Milestone 7 — art and audio production
- Blender-authored original character meshes, facial topology and facial rigs.
- Original vehicles with complete interiors, wheel/suspension rigs and LODs.
- PBR material sets: albedo, normal, roughness, metallic and AO.
- High-quality environment assets, decals, signage and props.
- Animation polish, facial expressions, ambient audio, original music and dialogue.
- Lighting/reflection tuning and weather-specific material response.

## Milestone 8 — optimization and release readiness
- Profiling, memory budgets, occlusion culling, LODs and world streaming.
- Save/load stress tests and crash recovery.
- Accessibility, localization, input rebinding and UI scaling.
- QA passes for missions, navigation, vehicles, NPCs and saves.
- Platform-specific research and compliance.

## Platform strategy
PC is the first development target. PS4/PS5 release requires Sony developer program access, platform SDKs, hardware testing, compliance and certification. A Godot PC prototype is not automatically a PlayStation build.

## Honest scope
A complete AAA-scale open world, photorealistic asset library and full campaign cannot be produced in one chat turn or by generating primitive meshes. Work in tested milestones. A feature is "implemented" only after its code/assets are in the repository and the project has been run and checked in Godot.
