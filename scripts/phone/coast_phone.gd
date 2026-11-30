extends CanvasLayer
## CoastPhone prototype: press P to open the phone and request a taxi.

const TaxiScript = preload("res://scripts/phone/taxi_car.gd")

var phone_panel: PanelContainer
var status_label: Label
var player: CharacterBody3D

func _ready() -> void:
    layer = 10
    _build_interface()
    phone_panel.visible = false

func _unhandled_input(event: InputEvent) -> void:
    if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_P:
        phone_panel.visible = not phone_panel.visible
        get_viewport().set_input_as_handled()

func _build_interface() -> void:
    var root := Control.new()
    root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    root.mouse_filter = Control.MOUSE_FILTER_IGNORE
    add_child(root)

    phone_panel = PanelContainer.new()
    phone_panel.name = "CoastPhonePanel"
    phone_panel.custom_minimum_size = Vector2(330, 300)
    phone_panel.set_anchors_preset(Control.PRESET_CENTER)
    phone_panel.position = Vector2(-165, -150)
    root.add_child(phone_panel)

    var style := StyleBoxFlat.new()
    style.bg_color = Color(0.035, 0.055, 0.075, 0.97)
    style.border_color = Color(0.22, 0.72, 0.78, 1.0)
    style.set_border_width_all(2)
    style.set_corner_radius_all(18)
    style.content_margin_left = 22
    style.content_margin_right = 22
    style.content_margin_top = 18
    style.content_margin_bottom = 18
    phone_panel.add_theme_stylebox_override("panel", style)

    var layout := VBoxContainer.new()
    layout.add_theme_constant_override("separation", 14)
    phone_panel.add_child(layout)

    var heading := Label.new()
    heading.text = "COAST PHONE"
    heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    heading.add_theme_font_size_override("font_size", 25)
    layout.add_child(heading)

    var subtitle := Label.new()
    subtitle.text = "Службы города"
    subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    subtitle.modulate = Color(0.68, 0.78, 0.84)
    layout.add_child(subtitle)

    var taxi_button := Button.new()
    taxi_button.text = "Вызвать такси"
    taxi_button.custom_minimum_size = Vector2(0, 54)
    taxi_button.pressed.connect(_request_taxi)
    layout.add_child(taxi_button)

    status_label = Label.new()
    status_label.text = "Такси приедет к персонажу."
    status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    status_label.custom_minimum_size = Vector2(0, 44)
    status_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    layout.add_child(status_label)

    var close_button := Button.new()
    close_button.text = "Закрыть"
    close_button.pressed.connect(func() -> void: phone_panel.visible = false)
    layout.add_child(close_button)

func _request_taxi() -> void:
    var players := get_tree().get_nodes_in_group("player")
    if players.is_empty():
        status_label.text = "Персонаж пока не найден."
        return
    player = players[0] as CharacterBody3D

    if not get_tree().get_nodes_in_group("taxi_car").is_empty():
        status_label.text = "Такси уже направляется к тебе."
        return

    var taxi := Node3D.new()
    taxi.name = "CoastTaxi"
    taxi.set_script(TaxiScript)
    taxi.set("target", player)
    var world := player.get_parent()
    world.add_child(taxi)
    taxi.global_position = player.global_position + Vector3(18.0, 0.0, 9.0)
    taxi.connect("arrived", Callable(self, "_on_taxi_arrived"))
    status_label.text = "Такси заказано. Машина уже едет!"

func _on_taxi_arrived() -> void:
    if is_instance_valid(status_label):
        status_label.text = "Такси приехало. Подойди к машине."
