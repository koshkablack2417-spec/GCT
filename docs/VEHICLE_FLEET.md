# GRAND COAST — Vehicle Fleet Specification

## Fleet target

The initial catalogue defines **24 original vehicle identities** across 9 gameplay classes. These are design/data entries, not 24 finished 3D models. The existing coupe, sport sedan and Terra SUV blockouts remain the first geometry prototypes.

## Vehicle classes

| Class | Planned identities | Gameplay role |
|---|---:|---|
| Sports / super | 4 | Responsive performance cars |
| Sports sedan | 1 | Fast everyday driving |
| City | 1 | Compact urban transport |
| Luxury | 2 | Premium comfort |
| SUV / off-road | 3 | Family and rough-road use |
| Utility / family | 5 | Vans, pickup, estate, minivan and truck |
| Classic | 2 | Collectible older designs |
| Service | 5 | Taxi, police and rescue traffic |
| Public transport | 1 | City bus |

## Data source

Runtime catalogue: `scripts/vehicles/vehicle_catalog.gd`

Each entry includes a stable ID, original model name, class, body type, seat count, target top speed, acceleration rating, handling rating, mass, drivetrain, paint options and unlock category.

Performance values are **design targets**, not measured physics. The vehicle controller must translate these values into Godot physics parameters and be tuned through playtesting.

## Original design rules

- All silhouettes, proportions, lamps, grilles, badges, dashboards and names must be independently designed.
- Vehicles may evoke broad automotive categories, but must not reproduce a manufacturer's protected design, logo, badge or exact model.
- License plates use fictional GCT registrations only.
- Police and rescue vehicles are fictional game props; no real emergency-service insignia.
- Paint options are selectable cosmetic presets; future garage work will add custom RGB/HSV paint, rims, wheel finish, window tint and interior trim.

## Production implementation order

1. **Driveable foundation:** one vehicle scene with stable enter/exit, steering, throttle, braking, reverse, handbrake, follow camera and collision.
2. **Shared vehicle resource:** move tuning values into a reusable data resource and connect this catalogue.
3. **Fleet geometry:** finish 3 base body rigs (coupe, sedan, SUV), then derive original variants with distinct proportions and authored mesh changes.
4. **Traffic population:** spawn a budgeted mix of compact cars, sedans, vans, taxis and service vehicles; avoid spawning all 24 at once.
5. **Garage:** vehicle selection, ownership, paint, wheel options, saved configuration and preview camera.
6. **Quality:** wheel/suspension animation, interior, lights, sound, LODs, collision proxies, damage visuals and performance profiling.

## Current limitations

This catalogue does not itself create meshes, drivable scenes, traffic AI, a dealership, garage UI or vehicle physics. Those must be implemented and validated in separate milestones. Existing procedural traffic cars are visual blockouts and currently move along a simple straight segment.
