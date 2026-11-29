# GRAND COAST — Production Bible

## 1. Product identity
- Title: GRAND COAST
- Short name: GCT
- Genre: third-person open-world life/adventure simulation.
- Setting: fictionalized, geographically grounded Costa del Sol environment.
- Initial district: Los Pacos / Fuengirola.
- Expansion district: Málaga, after first district is playable and performant.
- Tone: contemporary Mediterranean life, cinematic but grounded.

## 2. Pillars
1. A believable place: recognizable street scale, coherent roads, architecture, landmarks and public spaces.
2. Responsive movement: readable camera, smooth locomotion, interaction animations and accessible controls.
3. Convincing vehicles: stable handling, wheel contact, suspension, steering, braking, audio and interiors.
4. Living routines: NPC schedules, traffic, weather, shops, family and school timetables.
5. Character-led stories: four protagonists, meaningful relationships, missions and optional free roam.
6. Production discipline: original assets, performance budgets, tested saves and incremental delivery.

## 3. Content boundaries
The project may use broad genre conventions common to open-world games, but must not reproduce GTA's proprietary map, mission scripts, character designs, UI artwork, logos, music, voice lines, models or source code. Every GCT character, vehicle, business, mission, map asset and interface element must be original or properly licensed.

## 4. World layout
- Los Pacos residential streets and hillside topology.
- Konstantin and Miroslava's home.
- CEIP Syalis-inspired school reconstruction, with three stepped campus levels as a broad site concept; unverified room details remain fictionalized.
- Miramar-inspired shopping destination; use original store names and signage.
- Fuengirola center, beach, marina and Castillo Sohail area.
- Málaga city expansion, port, waterfront and urban districts.
- Roads, junctions, parking, sidewalks, crossings, traffic signs and street furniture.

Use real-world geography only as a reference for public street layout and broad building massing. Do not imply private interiors or exact classroom layouts without reliable reference material.

## 5. Playable characters
- Konstantin and Miroslava are available at new game.
- Yashin and Lucy unlock through story progression.
- Konstantin is close friends with Yashin; Miroslava is close friends with Lucy.
- Konstantin and Miroslava are a couple; Yashin and Lucy are a couple.
- Switching uses the D-pad Down character wheel; only unlocked and available characters can be selected.
- Each character requires a distinct original rig, wardrobe palette, animations and mission flags.

## 6. Input baseline
Controller mapping is configurable. Default target:
- R2: accelerate / drive forward.
- L2: brake; reverse when stopped/near-stopped.
- Left stick: movement/steering.
- Right stick: camera.
- D-pad Up: phone.
- Hold D-pad Down: character wheel.
- Triangle: vehicle customization at supported locations.
- Circle: interact / enter or exit vehicle.
- Cross: jump / confirm.
- Square: handbrake in vehicle.
- Options: pause.
- Touchpad: map.
- Create/Share: optional photo-mode shortcut; provide an in-game alternative.
Input IDs must be tested on DualShock 4, DualSense and supported PC drivers; never assume all OS mappings are identical.

## 7. Vehicle catalogue direction
Create fictional marques and silhouettes:
- GCT Vortex: low two-seat performance coupe.
- GCT Rosso: compact sports coupe.
- GCT Falcon: premium sports sedan.
- GCT Terra: family SUV.
- Additional utility, compact, van and service vehicles later.
Every vehicle needs original grille, lamp signature, body proportions, badge, dashboard, seats, steering wheel, wheel design and sound. No direct copies of licensed cars or logos.

## 8. Systems catalogue
### Player
Third-person movement, camera collision, sprint, jump, interaction, contextual animation, clothing and hair customization.

### Vehicles
Enter/exit, seat position, throttle, brake/reverse, steering, handbrake, wheel rotation, suspension, traction, collisions, lights, horn, camera, garage customization and save persistence.

### World
World streaming, collision, navmesh, traffic lanes, pedestrians, traffic lights, weather, day/night, ambient audio, map, minimap and GPS routing.

### Missions
Mission state machine: locked -> available -> active -> completed/failed. Objectives, markers, dialogue, checkpoints, rewards, unlock flags, save integration and replay support.

### Phone
CoastChat, contacts, map, camera, vehicle garage, mission list, music and settings. Phone UI must be navigable by controller.

### Life simulation
Home routines, shopping, family relationships, child age stages, care interactions, school timetable, drop-off/pick-up and parent events. A newborn must grow through age stages before primary school eligibility.

### Wanted/attention
Five fictional levels, escalating patrol presence and search state as game AI. Keep this as abstract game logic and non-graphic presentation; do not model real-world tactical procedures.

### Save system
Multiple save slots, versioned schema, atomic writes where possible, validation, migration, autosave checkpoints and recovery from invalid files.

## 9. Visual quality bar
- Meshes: clean topology, correct scale, weighted normals, UVs and sensible material slots.
- Materials: physically based albedo, normal, roughness, metallic and AO textures.
- Lighting: natural sun/sky, baked or carefully managed indirect lighting, contact shadows and reflection probes/SSR where supported.
- Characters: deformation-safe topology, skeleton, facial rig, cloth/hair strategy and animation blending.
- Vehicles: detailed exterior/interior, wheel/suspension rigs, glass, lights, decals, LODs and collision proxies.
- Environments: modular kits, decals, varied props, vegetation, believable wear, interiors and occlusion.
- Audio: spatial ambience, footsteps, engine layers, tires, doors, UI and original music.
- Performance: profile on target hardware; define budgets before asset proliferation.

Primitive meshes are blockout only and do not meet this quality bar.

## 10. First vertical slice acceptance criteria
- Project imports and launches in the chosen Godot 4 version without script errors.
- One small street block has coherent road/sidewalk/building collision.
- Player moves, turns, idles and interacts reliably.
- One car can be entered, driven, braked, reversed, parked and exited.
- One mission can be started, progressed, completed and saved.
- New Game, Continue and at least three save slots work.
- No softlocks in the mission.
- Stable performance target is documented and measured.

## 11. Production sequence
Do not build the whole city before the vertical slice works. Finish and validate one representative street, vehicle, character, interior and mission. Then scale the same proven pipeline to additional districts and content.

## 12. Honest status labels
Use one of: Planned, Blockout, Implemented (untested), Tested, Production-ready. Do not describe a blockout or documentation entry as a completed gameplay feature.
