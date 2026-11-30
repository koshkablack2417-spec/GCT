extends Node
## Registers keyboard and generic joypad inputs for GCT.
## Validate trigger/axis behavior with each controller driver and allow rebinding.

const BUTTONS := {
    "phone": JOY_BUTTON_DPAD_UP,
    "character_wheel": JOY_BUTTON_DPAD_DOWN,
    "customize": JOY_BUTTON_Y,
    "interact": JOY_BUTTON_B,
    "jump": JOY_BUTTON_A,
    "handbrake": JOY_BUTTON_X,
    "pause": JOY_BUTTON_START,
    "map": JOY_BUTTON_TOUCHPAD,
    "aim": JOY_BUTTON_LEFT_SHOULDER,
    "fire": JOY_BUTTON_RIGHT_SHOULDER
}

func _ready() -> void:
    for action_name in BUTTONS:
        _bind_button(action_name, BUTTONS[action_name])

    _bind_key("move_forward", KEY_W)
    _bind_key("move_back", KEY_S)
    _bind_key("move_left", KEY_A)
    _bind_key("move_right", KEY_D)
    _bind_key("jump", KEY_SPACE)
    _bind_key("interact", KEY_E)
    _bind_key("accelerate", KEY_W)
    _bind_key("reverse", KEY_S)
    _bind_key("steer_left", KEY_A)
    _bind_key("steer_right", KEY_D)
    _bind_key("handbrake", KEY_SPACE)
    _bind_key("sprint", KEY_SHIFT)
    _bind_key("pause", KEY_ESCAPE)

    _bind_axis("move_forward", JOY_AXIS_LEFT_Y, -1.0)
    _bind_axis("move_back", JOY_AXIS_LEFT_Y, 1.0)
    _bind_axis("move_left", JOY_AXIS_LEFT_X, -1.0)
    _bind_axis("move_right", JOY_AXIS_LEFT_X, 1.0)
    _bind_axis("steer_left", JOY_AXIS_LEFT_X, -1.0)
    _bind_axis("steer_right", JOY_AXIS_LEFT_X, 1.0)
    _bind_axis("accelerate", JOY_AXIS_TRIGGER_RIGHT, 1.0)
    _bind_axis("reverse", JOY_AXIS_TRIGGER_LEFT, 1.0)

func _bind_button(action_name: String, button_index: int) -> void:
    _ensure_action(action_name)
    var event := InputEventJoypadButton.new()
    event.button_index = button_index
    if not InputMap.action_has_event(action_name, event):
        InputMap.action_add_event(action_name, event)

func _bind_axis(action_name: String, axis: JoyAxis, axis_value: float) -> void:
    _ensure_action(action_name)
    var event := InputEventJoypadMotion.new()
    event.axis = axis
    event.axis_value = axis_value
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
