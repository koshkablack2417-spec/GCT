# PlayStation 4 / PlayStation 5 Controls

The game uses Godot's generic joypad layer. Button/axis IDs can vary by operating system and controller driver; validate on actual DualShock 4 and DualSense hardware and keep rebinding available.

## Default layout

| Input | On foot | In a vehicle |
|---|---|---|
| Left stick | Move | Steer |
| Right stick | Camera (planned) | Camera (planned) |
| D-pad Up | Open CoastPhone | Open CoastPhone |
| D-pad Down | Character selection | Character selection |
| Triangle | Vehicle customization (planned) | Vehicle customization (planned) |
| Circle | Context interaction / enter or exit vehicle | Exit vehicle |
| Cross | Jump | — |
| Square | Context action | Handbrake |
| L2 | — | Brake; reverse after slowing |
| R2 | — | Accelerate |
| Start | Pause | Pause |

## Keyboard fallback

- WASD: move / steer.
- E: enter or exit a nearby vehicle.
- Space: jump on foot / handbrake in a vehicle.
- W: accelerate; S: brake/reverse; A/D: steer.
- P: open CoastPhone.
- Escape: pause (pause menu integration remains pending).

## Current implementation boundary

Vehicle interaction, the parked starter coupe, basic arcade driving, a vehicle follow camera and generic joypad bindings are implemented as a prototype. Camera orbit, suspension, wheel animation, vehicle damage, interior view, input rebinding and hardware-specific testing are still pending. Do not treat this mapping as validated on a physical console controller until tested.
