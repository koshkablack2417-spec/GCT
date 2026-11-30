extends CharacterBody3D
## Temporary GCT third-person controller with a basic swimming state.
## Replace the capsule with a rigged character and AnimationTree later.

@export var move_speed: float = 5.0
@export var acceleration: float = 14.0
@export var gravity: float = 18.0
@export var swim_speed: float = 3.0
var swimming := false
var swim_zone: Area3D

func _ready() -> void:
    add_to_group("player")
    var swim_nodes := get_tree().get_nodes_in_group("swim_zone")
    if not swim_nodes.is_empty():
        swim_zone = swim_nodes[0] as Area3D
    var pivot := Node3D.new()
    pivot.name = "CameraPivot"
    add_child(pivot)
    pivot.position = Vector3(0.8, 1.0, 3.8)
    var camera := Camera3D.new()
    camera.name = "Camera3D"
    camera.current = true
    camera.position = Vector3(0.0, 1.0, 5.0)
    pivot.add_child(camera)

func _physics_process(delta: float) -> void:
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
