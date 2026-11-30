extends CanvasLayer
## In-game Options overlay. Options/pause itself is intentionally not rebindable.

var root_panel: PanelContainer
var page_content: VBoxContainer
var page_title: Label
var status_label: Label
var listening_action := ""
var rebind_buttons: Dictionary = {}
var is_open := false

const REBINDABLE_ACTIONS := {
    "interact": "Взаимодействие / сесть-выйти из машины",
    "jump": "Прыжок",
    "handbrake": "Ручной тормоз",
    "phone": "Открыть CoastPhone",
    "character_wheel": "Выбор персонажа",
    "customize": "Настройка автомобиля"
}

func _ready() -> void:
    process_mode = Node.PROCESS_MODE_ALWAYS
    layer = 100
    _build_ui()
    visible = false

func _input(event: InputEvent) -> void:
    if not listening_action.is_empty():
        if event is InputEventKey and event.pressed and not event.echo:
            if event.keycode == KEY_ESCAPE:
                listening_action = ""
                _show_controls_page()
            else:
                _apply_rebind(event)
            get_viewport().set_input_as_handled()
            return
        if event is InputEventJoypadButton and event.pressed:
            _apply_rebind(event)
            get_viewport().set_input_as_handled()
            return

    if event.is_action_pressed("pause") and not (event is InputEventKey and event.echo):
        toggle_menu()
        get_viewport().set_input_as_handled()

func toggle_menu() -> void:
    if is_open:
        close_menu()
    else:
        open_menu()

func open_menu() -> void:
    is_open = true
    visible = true
    get_tree().paused = true
    _show_home_page()

func close_menu() -> void:
    listening_action = ""
    is_open = false
    visible = false
    get_tree().paused = false

func _build_ui() -> void:
    var shade := ColorRect.new()
    shade.color = Color(0.015, 0.025, 0.04, 0.78)
    shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(shade)

    root_panel = PanelContainer.new()
    root_panel.set_anchors_preset(Control.PRESET_CENTER)
    root_panel.position = Vector2(-470, -310)
    root_panel.size = Vector2(940, 620)
    root_panel.custom_minimum_size = Vector2(940, 620)
    add_child(root_panel)

    var outer := VBoxContainer.new()
    outer.add_theme_constant_override("separation", 14)
    root_panel.add_child(outer)

    var header := HBoxContainer.new()
    outer.add_child(header)
    var heading := Label.new()
    heading.text = "GRAND COAST   /   OPTIONS"
    heading.add_theme_font_size_override("font_size", 25)
    heading.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    header.add_child(heading)
    var close_button := Button.new()
    close_button.text = "ПРОДОЛЖИТЬ  [OPTIONS]"
    close_button.pressed.connect(close_menu)
    header.add_child(close_button)

    var separator := HSeparator.new()
    outer.add_child(separator)
    page_title = Label.new()
    page_title.add_theme_font_size_override("font_size", 21)
    outer.add_child(page_title)
    page_content = VBoxContainer.new()
    page_content.size_flags_vertical = Control.SIZE_EXPAND_FILL
    page_content.add_theme_constant_override("separation", 10)
    outer.add_child(page_content)
    status_label = Label.new()
    status_label.text = "Options — фиксированная кнопка и не переназначается."
    status_label.modulate = Color(0.7, 0.82, 0.9)
    outer.add_child(status_label)

func _clear_page(title: String) -> void:
    page_title.text = title
    for child in page_content.get_children():
        child.queue_free()
    rebind_buttons.clear()

func _add_menu_button(caption: String, callback: Callable) -> void:
    var button := Button.new()
    button.text = caption
    button.custom_minimum_size = Vector2(0, 52)
    button.pressed.connect(callback)
    page_content.add_child(button)

func _show_home_page() -> void:
    _clear_page("ПАУЗА")
    _add_menu_button("КАРТА МИРА", _show_map_page)
    _add_menu_button("НАСТРОЙКИ", _show_settings_page)
    _add_menu_button("УПРАВЛЕНИЕ И КНОПКИ", _show_controls_page)
    _add_menu_button("ПРОДОЛЖИТЬ ИГРУ", close_menu)
    _add_menu_button("В ГЛАВНОЕ МЕНЮ", _return_to_main_menu)
    status_label.text = "Нажми Options / Start, чтобы открыть или закрыть это меню."

func _show_map_page() -> void:
    _clear_page("КАРТА МИРА")
    var map_frame := Panel.new()
    map_frame.custom_minimum_size = Vector2(0, 390)
    map_frame.size_flags_vertical = Control.SIZE_EXPAND_FILL
    page_content.add_child(map_frame)

    var sea := ColorRect.new()
    sea.color = Color(0.055, 0.20, 0.28)
    sea.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    map_frame.add_child(sea)

    var coast := ColorRect.new()
    coast.color = Color(0.67, 0.66, 0.49)
    coast.position = Vector2(0, 0)
    coast.size = Vector2(870, 390)
    map_frame.add_child(coast)

    var water := ColorRect.new()
    water.color = Color(0.055, 0.20, 0.28)
    water.position = Vector2(565, 0)
    water.size = Vector2(305, 390)
    map_frame.add_child(water)

    _map_road(map_frame, Vector2(45, 70), Vector2(500, 9), -0.10)
    _map_road(map_frame, Vector2(90, 180), Vector2(440, 8), 0.16)
    _map_road(map_frame, Vector2(180, 25), Vector2(8, 320), 0.0)
    _map_road(map_frame, Vector2(390, 25), Vector2(8, 320), 0.0)
    _map_road(map_frame, Vector2(485, 20), Vector2(8, 330), 0.0)

    _map_marker(map_frame, Vector2(135, 95), "LOS PACOS")
    _map_marker(map_frame, Vector2(325, 210), "FUENGIROLA")
    _map_marker(map_frame, Vector2(480, 115), "MIRAMAR")
    _map_marker(map_frame, Vector2(700, 180), "MEDITERRANEAN SEA")
    status_label.text = "Схематическая карта прототипа. GPS-маршруты и точные игровые маркеры будут подключены отдельно."
    _add_menu_button("НАЗАД", _show_home_page)

func _map_road(parent: Control, pos: Vector2, dimensions: Vector2, angle: float) -> void:
    var road := ColorRect.new()
    road.color = Color(0.88, 0.84, 0.72)
    road.position = pos
    road.size = dimensions
    road.rotation = angle
    parent.add_child(road)

func _map_marker(parent: Control, pos: Vector2, caption: String) -> void:
    var dot := ColorRect.new()
    dot.color = Color(0.83, 0.27, 0.16)
    dot.position = pos
    dot.size = Vector2(12, 12)
    parent.add_child(dot)
    var label := Label.new()
    label.text = caption
    label.position = pos + Vector2(16, -5)
    label.add_theme_color_override("font_color", Color(0.08, 0.10, 0.10))
    label.add_theme_font_size_override("font_size", 14)
    parent.add_child(label)

func _show_settings_page() -> void:
    _clear_page("НАСТРОЙКИ")
    var volume_label := Label.new()
    volume_label.text = "Громкость игры"
    page_content.add_child(volume_label)
    var volume := HSlider.new()
    volume.min_value = 0.0
    volume.max_value = 1.0
    volume.step = 0.05
    volume.value = db_to_linear(AudioServer.get_bus_volume_db(0))
    volume.custom_minimum_size = Vector2(0, 32)
    volume.value_changed.connect(func(value: float):
        AudioServer.set_bus_volume_db(0, linear_to_db(maxf(value, 0.001)))
    )
    page_content.add_child(volume)
    var note := Label.new()
    note.text = "Дополнительные параметры графики, языка и субтитров будут добавлены по мере подключения соответствующих систем."
    note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    page_content.add_child(note)
    _add_menu_button("НАЗАД", _show_home_page)

func _show_controls_page() -> void:
    _clear_page("УПРАВЛЕНИЕ — ВЫБЕРИ ДЕЙСТВИЕ")
    var info := Label.new()
    info.text = "Выбери действие, затем нажми новую кнопку на клавиатуре или геймпаде. Переназначение Options недоступно."
    info.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    page_content.add_child(info)
    for action_name in REBINDABLE_ACTIONS:
        var row := HBoxContainer.new()
        page_content.add_child(row)
        var action_label := Label.new()
        action_label.text = REBINDABLE_ACTIONS[action_name]
        action_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
        row.add_child(action_label)
        var bind_button := Button.new()
        bind_button.custom_minimum_size = Vector2(260, 42)
        bind_button.text = "НАЗНАЧИТЬ: " + InputSetup.get_action_bindings_text(action_name)
        bind_button.pressed.connect(_begin_rebind.bind(action_name))
        row.add_child(bind_button)
        rebind_buttons[action_name] = bind_button
    _add_menu_button("НАЗАД", _show_home_page)
    status_label.text = "Клавиатура и геймпад настраиваются отдельно."

func _begin_rebind(action_name: String) -> void:
    listening_action = action_name
    status_label.text = "Нажми новую кнопку. Escape — отмена."
    if rebind_buttons.has(action_name):
        rebind_buttons[action_name].text = "ОЖИДАНИЕ КНОПКИ..."

func _apply_rebind(event: InputEvent) -> void:
    var action_name := listening_action
    listening_action = ""
    InputSetup.rebind_action(action_name, event)
    status_label.text = "Назначено: " + REBINDABLE_ACTIONS.get(action_name, action_name)
    _show_controls_page()

func _return_to_main_menu() -> void:
    get_tree().paused = false
    is_open = false
    get_tree().change_scene_to_file("res://scenes/menu.tscn")
