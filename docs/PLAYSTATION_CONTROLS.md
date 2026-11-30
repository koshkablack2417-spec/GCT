# PlayStation 4 / PlayStation 5 Controls

The game uses Godot's generic joypad layer. Button/axis IDs can vary by operating system and controller driver; validate on actual DualShock 4 and DualSense hardware.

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
| Options / Start | Open or close pause menu | Open or close pause menu |

## Options menu

During gameplay, Options (or Escape on keyboard) opens the pause overlay. It contains a world-map schematic, a settings page with master volume, a controls page for rebinding supported actions, Continue and return-to-main-menu actions.

The Options/pause action is intentionally fixed and cannot be rebound from the Controls page. Other actions can be rebound independently for keyboard and joypad. Custom bindings are stored locally in `user://gct_controls.cfg`.

## Keyboard fallback

- WASD: move / steer.
- E: enter or exit a nearby vehicle by default.
- Space: jump on foot / handbrake in a vehicle by default.
- W: accelerate; S: brake/reverse; A/D: steer.
- Escape: open or close pause menu.

## Current implementation boundary

The pause overlay, map schematic, master-volume slider, and basic key/button rebinding are implemented as a prototype. The map is not yet connected to live player position, GPS routing, mission markers or zoom. Graphics, language and subtitle controls remain planned. Camera orbit, suspension, wheel animation, vehicle damage, interior view and hardware-specific testing remain pending. Do not treat this mapping as validated on a physical console controller until tested.
