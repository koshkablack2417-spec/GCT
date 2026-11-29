extends Node
## Registers the shared PlayStation-style input actions.
## Common Godot/SDL joypad IDs are used; validate and allow rebinding per device.

const BUTTONS := {
    "phone": JOY_BUTTON_DPAD_UP,
    "character_wheel": JOY_BUTTON_DPAD_DOWN,
    "customize": JOY_BUTTON_Y,
    "interact": JOY_BUTTON_B,
    "jump": JOY_BUTTON_A,
    "brake": JOY_BUTTON_X,
    "pause": JOY_BUTTON_START,
    "map": JOY_BUTTON_TOUCHPAD,
    "aim": JOY_BUTTON_LEFT_SHOULDER,
    "fire": JOY_BUTTON_RIGHT_SHOULDER,
    "handbrake": JOY_BUTTON_RIGHT_SHOULDER
}

func _ready() -> void:
    for action_name in BUTTONS:
        _bind_button(action_name, BUTTONS[action_name])
    _bind_key("accelerate", KEY_W)
    _bind_key("reverse", KEY_S)
    _bind_key("steer_left", KEY_A)
    _bind_key("steer_right", KEY_D)
    _bind_key("sprint", KEY_SHIFT)
    _bind_key("pause", KEY_ESCAPE)

func _bind_button(action_name: String, button_index: int) -> void:
    _ensure_action(action_name)
    var event := InputEventJoypadButton.new()
    event.button_index = button_index
    if not InputMap.action_has_event(action_name, event):
        InputMap.action_add_event(action_name, event)

func _bind_key(action_name: String, keycode: Key) -> void:
    _ensure_action(action_name)
    var event := InputEventKey.new()
    event.physical_keycode = keycode
    if not InputMap.action_has_event(action_name, event):
        InputMap.action_add_event(action_name, event)

func _ensure_action(action_name: String) -> void:
    if not InputMap.has_action(action_name):
        InputMap.add_action(action_name)
