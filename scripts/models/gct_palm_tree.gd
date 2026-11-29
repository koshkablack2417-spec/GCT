extends Node3D
## Low-cost procedural Mediterranean palm for street dressing.
@export var trunk_height := 5.0
@export var leaf_count := 8

func _ready() -> void:
    var bark := StandardMaterial3D.new()
    bark.albedo_color = Color(0.36, 0.23, 0.13)
    var leaf := StandardMaterial3D.new()
    leaf.albedo_color = Color(0.12, 0.31, 0.16)
    var trunk := MeshInstance3D.new()
    var cylinder := CylinderMesh.new()
    cylinder.top_radius = 0.18
    cylinder.bottom_radius = 0.32
    cylinder.height = trunk_height
    trunk.mesh = cylinder
    trunk.position.y = trunk_height * 0.5
    trunk.material_override = bark
    add_child(trunk)
    for i in range(leaf_count):
        var frond := MeshInstance3D.new()
        var leaf_mesh := BoxMesh.new()
        leaf_mesh.size = Vector3(0.22, 0.10, 2.7)
        frond.mesh = leaf_mesh
        frond.position = Vector3(0, trunk_height, 0)
        frond.rotation.y = TAU * float(i) / leaf_count
        frond.rotation.x = -0.35
        frond.material_override = leaf
        add_child(frond)
