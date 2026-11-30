extends Node3D
## Lightweight placeholder pedestrian walking between sidewalk endpoints.
@export var walk_speed := 1.2
@export var min_x := -70.0
@export var max_x := 70.0
var direction := 1.0

func _process(delta: float) -> void:
    position.x += walk_speed * direction * delta
    if position.x >= max_x:
        direction = -1.0
    elif position.x <= min_x:
        direction = 1.0
    rotation.y = 0.0 if direction > 0.0 else PI
