# GRAND COAST — Vehicle Interaction Prototype

## Implemented

- The starter GCT coupe is placed near the player spawn in the first coastal blockout.
- Every scene using `scripts/car_controller.gd` joins the `drivable_vehicle` group.
- The player scans for the nearest drivable vehicle within the configured interaction radius.
- A contextual prompt appears when a vehicle is close enough.
- Press E or Circle to enter; the player mesh is hidden and the player collision is disabled while seated.
- A dedicated follow camera is attached to the vehicle while driving.
- Press E or Circle again to exit beside the vehicle.
- Vehicle controls use W/S/A/D or the generic controller bindings: R2 accelerate, L2 brake/reverse, left stick steer, Square handbrake.
- The controller only applies player driving input while the vehicle has an active driver.

## Physics model

This is an arcade prototype built on `RigidBody3D`, central engine/brake forces, yaw torque, linear damping and lateral grip. It is not a suspension-based wheel simulation. Handling values need iteration after running the project in Godot and testing with a controller.

## Known limitations

- No door opening, seat animation, passenger system or interior camera.
- The player is hidden rather than animated into a seat.
- The vehicle camera is a fixed follow offset; no spring arm, collision avoidance or mouse/right-stick orbit yet.
- Wheels are visual meshes and do not have physical suspension or steering rigs.
- Only the coupe is placed as a player-drivable starter vehicle in the map. The sedan and SUV scenes can use the same controller, but still need in-world spawn/garage integration.
- Godot import/runtime validation and physical controller testing have not yet been performed.
