extends Node
## Registers defaults and persists user-selected keyboard/gamepad bindings.
const CONFIG_PATH := "user://gct_controls.cfg"
const BUTTONS := {"phone": JOY_BUTTON_DPAD_UP, "character_wheel": JOY_BUTTON_DPAD_DOWN, "customize": JOY_BUTTON_Y, "interact": JOY_BUTTON_B, "jump": JOY_BUTTON_A, "handbrake": JOY_BUTTON_X, "pause": JOY_BUTTON_START, "map": JOY_BUTTON_TOUCHPAD, "aim": JOY_BUTTON_LEFT_SHOULDER, "fire": JOY_BUTTON_RIGHT_SHOULDER}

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
    _load_custom_bindings()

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

func rebind_action(action_name: String, event: InputEvent) -> void:
    if action_name == "pause" or not InputMap.has_action(action_name):
        return
    if event is InputEventJoypadButton and event.button_index == JOY_BUTTON_START:
        return
    if event is InputEventKey and (event.keycode == KEY_ESCAPE or event.physical_keycode == KEY_ESCAPE):
        return
    var is_key := event is InputEventKey
    var is_button := event is InputEventJoypadButton
    if not is_key and not is_button:
        return
    for old_event in InputMap.action_get_events(action_name):
        if (is_key and old_event is InputEventKey) or (is_button and old_event is InputEventJoypadButton):
            InputMap.action_erase_event(action_name, old_event)
    InputMap.action_add_event(action_name, event.duplicate())
    _save_binding(action_name, event)

func get_action_label(action_name: String) -> String:
    if not InputMap.has_action(action_name):
        return "—"
    for event in InputMap.action_get_events(action_name):
        if event is InputEventJoypadButton:
            return _joy_button_name(event.button_index)
        if event is InputEventKey:
            return OS.get_keycode_string(event.physical_keycode)
    return "—"

func get_action_bindings_text(action_name: String) -> String:
    if not InputMap.has_action(action_name):
        return "—"
    var keyboard_labels: Array[String] = []
    var controller_labels: Array[String] = []
    for event in InputMap.action_get_events(action_name):
        if event is InputEventKey:
            keyboard_labels.append(OS.get_keycode_string(event.physical_keycode))
        elif event is InputEventJoypadButton:
            controller_labels.append(_joy_button_name(event.button_index))
    var parts: Array[String] = []
    if not controller_labels.is_empty():
        parts.append("Геймпад: " + ", ".join(controller_labels))
    if not keyboard_labels.is_empty():
        parts.append("Клавиатура: " + ", ".join(keyboard_labels))
    return " | ".join(parts) if not parts.is_empty() else "—"

func _joy_button_name(button_index: int) -> String:
    match button_index:
        JOY_BUTTON_A: return "КРЕСТ"
        JOY_BUTTON_B: return "КРУГ"
        JOY_BUTTON_X: return "КВАДРАТ"
        JOY_BUTTON_Y: return "ТРЕУГОЛЬНИК"
        JOY_BUTTON_START: return "OPTIONS"
        JOY_BUTTON_BACK: return "SHARE"
        JOY_BUTTON_LEFT_SHOULDER: return "L1"
        JOY_BUTTON_RIGHT_SHOULDER: return "R1"
        JOY_BUTTON_DPAD_UP: return "↑"
        JOY_BUTTON_DPAD_DOWN: return "↓"
        JOY_BUTTON_DPAD_LEFT: return "←"
        JOY_BUTTON_DPAD_RIGHT: return "→"
        _: return "КНОПКА " + str(button_index)

func _save_binding(action_name: String, event: InputEvent) -> void:
    var config := ConfigFile.new()
    config.load(CONFIG_PATH)
    if event is InputEventKey:
        config.set_value("bindings", action_name, {"kind": "key", "code": int(event.physical_keycode)})
    elif event is InputEventJoypadButton:
        config.set_value("bindings", action_name, {"kind": "button", "code": event.button_index})
    config.save(CONFIG_PATH)

func _load_custom_bindings() -> void:
    var config := ConfigFile.new()
    if config.load(CONFIG_PATH) != OK:
        return
    for action_name in config.get_section_keys("bindings"):
        if action_name == "pause" or not InputMap.has_action(action_name):
            continue
        var saved: Dictionary = config.get_value("bindings", action_name, {})
        var event: InputEvent
        if saved.get("kind", "") == "key":
            var key_event := InputEventKey.new()
            key_event.physical_keycode = int(saved.get("code", 0))
            event = key_event
        elif saved.get("kind", "") == "button":
            var button_event := InputEventJoypadButton.new()
            button_event.button_index = int(saved.get("code", 0))
            event = button_event
        if event != null:
            for old_event in InputMap.action_get_events(action_name):
                if (event is InputEventKey and old_event is InputEventKey) or (event is InputEventJoypadButton and old_event is InputEventJoypadButton):
                    InputMap.action_erase_event(action_name, old_event)
            InputMap.action_add_event(action_name, event)
