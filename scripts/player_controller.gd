extends CharacterBody3D
## Temporary controller for the first GCT vertical slice.
## Replace the capsule with an original rigged character model later.

@export var move_speed: float = 5.0
@export var acceleration: float = 14.0
@export var gravity: float = 18.0

func _ready() -> void:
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
    var input_vector := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
    var direction := Vector3(input_vector.x, 0.0, input_vector.y).normalized()
    var target := direction * move_speed
    velocity.x = move_toward(velocity.x, target.x, acceleration * delta)
    velocity.z = move_toward(velocity.z, target.z, acceleration * delta)
    if not is_on_floor():
        velocity.y -= gravity * delta
    elif velocity.y < 0.0:
        velocity.y = 0.0
    move_and_slide()
