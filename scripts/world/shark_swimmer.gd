extends Node3D
## Ambient, non-hostile shark silhouette for the coastal water.
## It keeps distance from the player and has no attack or damage behavior.
@export var swim_radius := 17.0
@export var swim_speed := 0.22
var phase := 0.0

func _ready() -> void:
    _make_model()

func _process(delta: float) -> void:
    phase += delta * swim_speed
    position.x = cos(phase) * swim_radius
    position.z = 92.0 + sin(phase) * swim_radius
    rotation.y = -phase
    position.y = -1.7 + sin(phase * 1.8) * 0.12

func _make_model() -> void:
    var skin := StandardMaterial3D.new()
    skin.albedo_color = Color(0.30, 0.39, 0.43)
    skin.roughness = 0.52
    var belly := StandardMaterial3D.new()
    belly.albedo_color = Color(0.72, 0.75, 0.72)
    var body := MeshInstance3D.new()
    var body_mesh := SphereMesh.new()
    body_mesh.radius = 0.85
    body_mesh.height = 1.7
    body.mesh = body_mesh
    body.scale = Vector3(0.72, 0.55, 2.15)
    body.material_override = skin
    add_child(body)
    var underside := MeshInstance3D.new()
    var belly_mesh := SphereMesh.new()
    belly_mesh.radius = 0.62
    belly_mesh.height = 1.24
    underside.mesh = belly_mesh
    underside.scale = Vector3(0.72, 0.35, 1.55)
    underside.position.y = -0.22
    underside.material_override = belly
    add_child(underside)
    _add_fin(Vector3(0, 0.55, -0.1), Vector3(0.16, 0.72, 0.52), skin)
    _add_fin(Vector3(0, 0.05, 1.45), Vector3(0.12, 0.65, 0.58), skin)
    _add_fin(Vector3(-0.02, -0.25, 0.15), Vector3(0.12, 0.12, 0.9), skin)

func _add_fin(pos: Vector3, size: Vector3, material: Material) -> void:
    var fin := MeshInstance3D.new()
    var mesh := BoxMesh.new()
    mesh.size = size
    fin.mesh = mesh
    fin.position = pos
    fin.material_override = material
    add_child(fin)
