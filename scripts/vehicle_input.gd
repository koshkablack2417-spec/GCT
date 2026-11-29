extends Node
## Registers the shared PlayStation-style input actions.
## Joypad button mappings follow Godot's common SDL layout and must be verified per device.

const BUTTONS := {
    "phone": JOY_BUTTON_DPAD_UP,
    "character_wheel": JOY_BUTTON_DPAD_DOWN,
    "customize": JOY_BUTTON_Y,
    "interact": JOY_BUTTON_B,
    "jump": JOY_BUTTON_A,
    "brake": JOY_BUTTON_X,
    "pause": JOY_BUTTON_START,
    "map": JOY_BUTTON_TOUCHPAD
}

func _ready() -> void:
    _bind_button("phone", BUTTONS.phone)
    _bind_button("character_wheel", BUTTONS.character_wheel)
    _bind_button("customize", BUTTONS.customize)
    _bind_button("interact", BUTTONS.interact)
    _bind_button("jump", BUTTONS.jump)
    _bind_button("brake", BUTTONS.brake)
    _bind_button("pause", BUTTONS.pause)
    _bind_button("map", BUTTONS.map)

func _bind_button(action_name: String, button_index: int) -> void:
    if not InputMap.has_action(action_name):
        InputMap.add_action(action_name)
    var event := InputEventJoypadButton.new()
    event.button_index = button_index
    if not InputMap.action_has_event(action_name, event):
        InputMap.action_add_event(action_name, event)
