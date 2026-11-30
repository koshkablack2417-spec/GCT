extends Node3D
## Decorative traffic prototype following a straight coastal road.
@export var travel_speed := 6.0
@export var min_x := -70.0
@export var max_x := 70.0
@export var travel_direction := 1.0

func _process(delta: float) -> void:
    position.x += travel_speed * travel_direction * delta
    if position.x > max_x:
        position.x = max_x
        travel_direction = -1.0
    elif position.x < min_x:
        position.x = min_x
        travel_direction = 1.0
    rotation.y = 0.0 if travel_direction > 0.0 else PI
