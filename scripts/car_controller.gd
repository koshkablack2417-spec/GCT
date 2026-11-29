extends RigidBody3D
## Early arcade-physics vehicle controller for the GCT prototype.
## Tune traction, steering, and suspension after testing with a real vehicle mesh.

@export var engine_force: float = 34.0
@export var reverse_force: float = 18.0
@export var steering_torque: float = 8.0
@export var max_speed: float = 32.0
@export var brake_strength: float = 12.0

func _physics_process(_delta: float) -> void:
    var throttle := Input.get_action_strength("accelerate")
    var reverse := Input.get_action_strength("reverse")
    var steer := Input.get_axis("steer_left", "steer_right")
    var forward := -global_transform.basis.z
    var forward_speed := linear_velocity.dot(forward)

    if throttle > 0.0 and forward_speed < max_speed:
        apply_central_force(forward * engine_force * throttle * mass)
    if reverse > 0.0:
        apply_central_force(-forward * reverse_force * reverse * mass)
    if absf(steer) > 0.05 and linear_velocity.length() > 0.8:
        apply_torque(Vector3.UP * -steer * steering_torque * mass)

    if Input.is_action_pressed("handbrake"):
        linear_velocity = linear_velocity.move_toward(Vector3.ZERO, brake_strength * get_physics_process_delta_time())
