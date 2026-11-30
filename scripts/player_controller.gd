extends CharacterBody3D
## GCT on-foot controller with vehicle enter/exit and swimming prototype.

@export var move_speed: float = 5.0
@export var acceleration: float = 14.0
@export var gravity: float = 18.0
@export var swim_speed: float = 3.0
@export var vehicle_interaction_range: float = 5.0

var swimming := false
var swim_zone: Area3D
var nearby_vehicle: RigidBody3D
var current_vehicle: RigidBody3D
var visual_node: Node3D
var collision_shape: CollisionShape3D
var player_camera: Camera3D
var hint_label: Label
var saved_collision_layer: int = 1
var saved_collision_mask: int = 1

func _ready() -> void:
    add_to_group("player")
    visual_node = get_node_or_null("Visual") as Node3D
    collision_shape = get_node_or_null("CollisionShape3D") as CollisionShape3D
    saved_collision_layer = collision_layer
    saved_collision_mask = collision_mask

    var swim_nodes := get_tree().get_nodes_in_group("swim_zone")
    if not swim_nodes.is_empty():
        swim_zone = swim_nodes[0] as Area3D

    var pivot := Node3D.new()
    pivot.name = "CameraPivot"
    add_child(pivot)
    player_camera = Camera3D.new()
    player_camera.name = "Camera3D"
    player_camera.position = Vector3(0.0, 2.7, 5.6)
    pivot.add_child(player_camera)
    player_camera.look_at(global_position + Vector3(0, 1.0, 0))
    player_camera.current = true
    _build_interaction_hint()

func _build_interaction_hint() -> void:
    var ui_layer := CanvasLayer.new()
    ui_layer.layer = 20
    add_child(ui_layer)

    hint_label = Label.new()
    hint_label.name = "InteractionHint"
    hint_label.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
    hint_label.offset_left = -230.0
    hint_label.offset_top = -92.0
    hint_label.offset_right = 230.0
    hint_label.offset_bottom = -42.0
    hint_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    hint_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
    hint_label.add_theme_font_size_override("font_size", 22)
    hint_label.add_theme_color_override("font_color", Color(0.96, 0.98, 1.0))
    hint_label.add_theme_color_override("font_shadow_color", Color(0.02, 0.03, 0.04, 0.9))
    hint_label.add_theme_constant_override("shadow_offset_x", 2)
    hint_label.add_theme_constant_override("shadow_offset_y", 2)
    hint_label.visible = false
    ui_layer.add_child(hint_label)

func _physics_process(delta: float) -> void:
    if is_instance_valid(current_vehicle):
        if Input.is_action_just_pressed("interact"):
            _exit_vehicle()
        return

    _update_nearby_vehicle()
    if Input.is_action_just_pressed("interact") and is_instance_valid(nearby_vehicle):
        _enter_vehicle(nearby_vehicle)

    if is_instance_valid(swim_zone):
        swimming = swim_zone.overlaps_body(self)
    else:
        swimming = false

    var input_vector := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
    var current_speed := swim_speed if swimming else move_speed
    var direction := Vector3(input_vector.x, 0.0, input_vector.y).normalized()
    var target := direction * current_speed
    velocity.x = move_toward(velocity.x, target.x, acceleration * delta)
    velocity.z = move_toward(velocity.z, target.z, acceleration * delta)

    if swimming:
        var vertical_target := 0.25
        if Input.is_action_pressed("jump"):
            vertical_target = 2.0
        elif Input.is_action_pressed("swim_down"):
            vertical_target = -1.8
        velocity.y = move_toward(velocity.y, vertical_target, 3.0 * delta)
    else:
        if not is_on_floor():
            velocity.y -= gravity * delta
        elif velocity.y < 0.0:
            velocity.y = 0.0
        if Input.is_action_just_pressed("jump") and is_on_floor():
            velocity.y = 5.0
    move_and_slide()

func _update_nearby_vehicle() -> void:
    nearby_vehicle = null
    var closest_distance := vehicle_interaction_range
    for candidate in get_tree().get_nodes_in_group("drivable_vehicle"):
        var vehicle := candidate as RigidBody3D
        if not is_instance_valid(vehicle):
            continue
        var distance := global_position.distance_to(vehicle.global_position)
        if distance <= closest_distance:
            closest_distance = distance
            nearby_vehicle = vehicle

    if is_instance_valid(nearby_vehicle):
        hint_label.text = "[" + InputSetup.get_action_label("interact") + "]  —  Сесть в автомобиль"
        hint_label.visible = true
    else:
        hint_label.visible = false

func _enter_vehicle(vehicle: RigidBody3D) -> void:
    if not is_instance_valid(vehicle) or not vehicle.has_method("set_player_driving"):
        return
    current_vehicle = vehicle
    velocity = Vector3.ZERO
    if is_instance_valid(visual_node):
        visual_node.visible = false
    if is_instance_valid(collision_shape):
        collision_shape.set_deferred("disabled", true)
    collision_layer = 0
    collision_mask = 0
    player_camera.current = false
    vehicle.call("set_player_driving", true)
    hint_label.text = "[" + InputSetup.get_action_label("interact") + "]  —  Выйти из автомобиля"
    hint_label.visible = true

func _exit_vehicle() -> void:
    if not is_instance_valid(current_vehicle):
        current_vehicle = null
        return
    var exit_position: Vector3 = current_vehicle.call("get_exit_position")
    var inherited_velocity: Vector3 = current_vehicle.linear_velocity
    current_vehicle.call("set_player_driving", false)
    current_vehicle = null
    global_position = exit_position
    velocity = Vector3(inherited_velocity.x * 0.15, 0.0, inherited_velocity.z * 0.15)
    collision_layer = saved_collision_layer
    collision_mask = saved_collision_mask
    if is_instance_valid(collision_shape):
        collision_shape.set_deferred("disabled", false)
    if is_instance_valid(visual_node):
        visual_node.visible = true
    player_camera.current = true
    hint_label.visible = false
