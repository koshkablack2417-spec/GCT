extends RigidBody3D
## GCT arcade vehicle controller. Input is active only while a player is driving.

@export var engine_acceleration: float = 9.0
@export var reverse_acceleration: float = 4.8
@export var steering_torque: float = 2.0
@export var max_speed: float = 42.0
@export var max_reverse_speed: float = 9.0
@export var brake_strength: float = 13.0
@export var lateral_grip: float = 3.8

var player_driving := false
var drive_camera: Camera3D

func _ready() -> void:
    add_to_group("drivable_vehicle")
    linear_damp = 0.22
    angular_damp = 2.6
    can_sleep = false
    contact_monitor = true
    max_contacts_reported = 6

func _physics_process(_delta: float) -> void:
    if not player_driving:
        return

    var throttle := Input.get_action_strength("accelerate")
    var reverse := Input.get_action_strength("reverse")
    var steer := Input.get_axis("steer_left", "steer_right")
    var forward := -global_transform.basis.z
    var right := global_transform.basis.x
    var forward_speed := linear_velocity.dot(forward)
    var lateral_speed := linear_velocity.dot(right)

    if throttle > 0.0 and forward_speed < max_speed:
        apply_central_force(forward * engine_acceleration * throttle * mass)

    if reverse > 0.0:
        if forward_speed > 1.2:
            apply_central_force(-forward * brake_strength * reverse * mass)
        elif forward_speed > -max_reverse_speed:
            apply_central_force(-forward * reverse_acceleration * reverse * mass)

    if absf(steer) > 0.04 and absf(forward_speed) > 0.35:
        var speed_factor := clampf(absf(forward_speed) / 8.0, 0.18, 1.0)
        apply_torque(Vector3.UP * -steer * steering_torque * mass * speed_factor)

    if absf(lateral_speed) > 0.05:
        apply_central_force(-right * lateral_speed * lateral_grip * mass)

    if Input.is_action_pressed("handbrake"):
        linear_velocity = linear_velocity.move_toward(Vector3.ZERO, brake_strength * 0.75 * get_physics_process_delta_time())

func set_player_driving(enabled: bool) -> void:
    player_driving = enabled
    sleeping = false
    if enabled:
        if not is_instance_valid(drive_camera):
            drive_camera = Camera3D.new()
            drive_camera.name = "VehicleFollowCamera"
            drive_camera.position = Vector3(0.0, 3.25, 7.4)
            drive_camera.rotation_degrees.x = -13.0
            drive_camera.fov = 76.0
            add_child(drive_camera)
        drive_camera.current = true
    elif is_instance_valid(drive_camera):
        drive_camera.queue_free()
        drive_camera = null

func get_exit_position() -> Vector3:
    return global_position + global_transform.basis.x.normalized() * 2.25 + Vector3.UP * 0.12
