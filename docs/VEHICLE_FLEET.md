# GRAND COAST — Vehicle Fleet Specification

## Fleet catalogue

The catalogue defines **24 original vehicle identities** across 12 classes. Entries carry stable IDs, body types, seats, target speed, acceleration and handling ratings, mass, drivetrain, paint options and unlock category.

Runtime data: `scripts/vehicles/vehicle_catalog.gd`.

## Procedural vehicle pipeline

- `scripts/procedural_car.gd` supports 18 reusable body blockout styles.
- `scripts/vehicles/vehicle_factory.gd` maps catalogue body types to visual styles, collision dimensions, handling values and paint presets.
- `scripts/car_controller.gd` provides the shared player-gated arcade controller.
- The first coastal blockout spawns seven drivable vehicles: coupe, sport sedan, SUV, hatchback, pickup, taxi and van.
- The coupe is parked close to the starting player; other examples are placed in two small parking/display areas.

## Classes and examples

| Class | Planned identities | Examples |
|---|---:|---|
| Sports / super | 4 | Sirocco, Marina, Vento GT, Nova RS |
| Sports sedan | 1 | Meridian |
| City | 1 | Vista |
| Luxury | 2 | Atlas L, Crown |
| SUV / off-road | 3 | Terra, Terra XL, Dune |
| Utility / family | 5 | Ranger, Courier, Family, Coastline, Hauler |
| Classic | 2 | Sol Classic, Avenida |
| Service | 5 | CityCab, CityCab XL, Patrol, Patrol XL, Rescue |
| Public transport | 1 | MetroBus |

## Original design rules

- All silhouettes, proportions, lamps, grilles, badges, dashboards and names must be independently designed.
- Vehicles may evoke broad automotive categories, but must not reproduce a manufacturer's protected design, logo, badge or exact model.
- License plates use fictional GCT registrations only.
- Police and rescue vehicles are fictional game props; no real emergency-service insignia.
- Paint options are selectable cosmetic presets; future garage work will add custom RGB/HSV paint, rims, wheel finish, window tint and interior trim.

## Automated smoke test

Run `godot --headless --path . --script res://tests/vehicle_fleet_smoke_test.gd` from the project root. This checks all 24 catalogue IDs, factory creation, driver controller registration and procedural mesh generation. It still needs to be run in a local Godot 4 installation.

## Production-quality work still required

The 24 catalogue entries are design data, not 24 individually sculpted, production-ready models. The 18 procedural body styles are greybox meshes. They still need Blender-authored topology, UVs, PBR textures, detailed interiors, glass, door seams, wheel rigs, suspension, lights, sound, LODs, collision tuning, damage visuals and performance profiling. Vehicle physics and the current map have not yet been run in Godot in this environment.
