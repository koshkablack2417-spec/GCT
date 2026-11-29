# PlayStation 4 / PlayStation 5 Controls

The game supports DualShock 4 and DualSense through Godot's generic joypad input layer. Exact button IDs can vary by operating system/driver, so validate on the target device and allow rebinding.

## Default layout

| Input | On-foot action | Vehicle action |
|---|---|---|
| Left stick | Move | Steer |
| Right stick | Camera | Camera |
| D-pad Up | Open phone | Open phone |
| Hold D-pad Down | Character selection | Character selection |
| D-pad Left / Right | Cycle quick item | Cycle radio / quick item |
| Triangle | Vehicle customization when beside a vehicle/garage; context action elsewhere | Vehicle customization at a garage |
| Circle | Context interaction / enter or exit vehicle | Exit vehicle |
| Cross (X) | Sprint / confirm | Confirm / context action |
| Square | Context action | Handbrake |
| L1 | Equipment wheel | Vehicle utility / radio category |
| L2 | Aim / focus | Brake and reverse |
| R1 | Context cover / quick action | Quick vehicle action |
| R2 | Use equipped tool / confirm action | Accelerate / drive forward |
| L3 | Toggle walk/run | Horn |
| R3 | Look behind | Look behind |
| Options | Pause menu | Pause menu |
| Create / Share | Photo mode shortcut (configurable) | Photo mode shortcut (configurable) |
| Touchpad | Map | Map |

## Character selection
Hold D-pad Down to open the character wheel. Select Konstantin, Miroslava, Yashin, or Lucy when unlocked. Initially, Konstantin and Miroslava are available; Yashin and Lucy unlock through the story.

## Vehicle driving behavior
- R2 applies throttle and moves the vehicle forward.
- L2 applies the brake; when the vehicle is stopped or moving slowly, continued L2 input selects reverse.
- Square applies the handbrake for sharp turns and parking maneuvers.
- Steering is controlled by the left stick.
- Include configurable steering sensitivity, trigger dead zones, and optional inverted controls.

## Safety and accessibility
- No real-world weapon guidance is part of this control spec.
- All actions can be rebound.
- Provide separate sensitivity settings for camera and aiming.
- Add vibration toggle, dead zones, and left/right-handed accessibility options.
- The Create/Share button may be unavailable to some controller drivers; provide an in-game menu alternative.

## Implementation note
The current prototype needs device testing before these mappings can be called verified on every PS4/PS5 controller and PC adapter.
