extends Node3D
## Friendly, non-combat taxi prototype that drives toward the player and stops nearby.

signal arrived

@export var travel_speed: float = 7.0
@export var stopping_distance: float = 4.5
var target: Node3D
var has_arrived := false

func _ready() -> void:
    add_to_group("taxi_car")
    _build_taxi()

func _process(delta: float) -> void:
    if has_arrived or not is_instance_valid(target):
        return
    var destination := target.global_position
    destination.y = global_position.y
    var offset := destination - global_position
    offset.y = 0.0
    if offset.length() <= stopping_distance:
        has_arrived = true
        arrived.emit()
        return
    var direction := offset.normalized()
    global_position += direction * travel_speed * delta
    rotation.y = atan2(-direction.x, -direction.z)

func _material(color: Color, roughness: float = 0.55) -> StandardMaterial3D:
    var material := StandardMaterial3D.new()
    material.albedo_color = color
    material.roughness = roughness
    return material

func _build_taxi() -> void:
    var yellow := _material(Color(0.96, 0.68, 0.08), 0.32)
    var dark_glass := _material(Color(0.055, 0.12, 0.16), 0.18)
    var black := _material(Color(0.025, 0.027, 0.03))
    _add_box("Body", Vector3(2.0, 0.68, 4.0), Vector3(0, 0.72, 0), yellow)
    _add_box("Cabin", Vector3(1.55, 0.72, 2.0), Vector3(0, 1.35, 0.0), dark_glass)
    _add_box("TaxiRoofSign", Vector3(0.72, 0.22, 0.32), Vector3(0, 1.86, -0.05), yellow)
    for x in [-1.0, 1.0]:
        for z in [-1.25, 1.25]:
            var wheel := MeshInstance3D.new()
            var wheel_mesh := CylinderMesh.new()
            wheel_mesh.top_radius = 0.36
            wheel_mesh.bottom_radius = 0.36
            wheel_mesh.height = 0.22
            wheel.mesh = wheel_mesh
            wheel.rotation_degrees.z = 90
            wheel.position = Vector3(x, 0.38, z)
            wheel.material_override = black
            add_child(wheel)

func _add_box(node_name: String, size: Vector3, pos: Vector3, material: Material) -> void:
    var mesh_instance := MeshInstance3D.new()
    mesh_instance.name = node_name
    var mesh := BoxMesh.new()
    mesh.size = size
    mesh_instance.mesh = mesh
    mesh_instance.position = pos
    mesh_instance.material_override = material
    add_child(mesh_instance)
