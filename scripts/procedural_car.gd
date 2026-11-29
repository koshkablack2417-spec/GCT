extends Node3D
## Procedural blockout vehicle. This creates original GCT geometry at runtime.
## Replace with authored Blender meshes/materials as the art pipeline matures.

@export_enum("COUPE", "SPORT_SEDAN", "SUV") var body_style: String = "COUPE"
@export var paint_color: Color = Color(0.08, 0.22, 0.38)
@export var wheel_radius: float = 0.38

func _ready() -> void:
    _build_vehicle()

func _material(color: Color, metallic: float = 0.0, roughness: float = 0.45) -> StandardMaterial3D:
    var mat := StandardMaterial3D.new()
    mat.albedo_color = color
    mat.metallic = metallic
    mat.roughness = roughness
    return mat

func _box(parent: Node3D, node_name: String, size: Vector3, pos: Vector3, mat: Material) -> void:
    var mesh_instance := MeshInstance3D.new()
    mesh_instance.name = node_name
    var mesh := BoxMesh.new()
    mesh.size = size
    mesh_instance.mesh = mesh
    mesh_instance.position = pos
    mesh_instance.material_override = mat
    parent.add_child(mesh_instance)

func _wheel(parent: Node3D, pos: Vector3, tire_mat: Material, rim_mat: Material) -> void:
    var tire := MeshInstance3D.new()
    tire.name = "Tire"
    var cylinder := CylinderMesh.new()
    cylinder.top_radius = wheel_radius
    cylinder.bottom_radius = wheel_radius
    cylinder.height = 0.22
    tire.mesh = cylinder
    tire.rotation_degrees.z = 90
    tire.position = pos
    tire.material_override = tire_mat
    parent.add_child(tire)

    var rim := MeshInstance3D.new()
    rim.name = "AlloyRim"
    var disc := CylinderMesh.new()
    disc.top_radius = wheel_radius * 0.57
    disc.bottom_radius = wheel_radius * 0.57
    disc.height = 0.235
    rim.mesh = disc
    rim.rotation_degrees.z = 90
    rim.position = pos
    rim.material_override = rim_mat
    parent.add_child(rim)

func _build_vehicle() -> void:
    var paint := _material(paint_color, 0.72, 0.24)
    var glass := _material(Color(0.035, 0.075, 0.10, 0.82), 0.35, 0.12)
    var rubber := _material(Color(0.018, 0.02, 0.023), 0.05, 0.88)
    var alloy := _material(Color(0.58, 0.62, 0.66), 0.85, 0.22)
    var dark := _material(Color(0.035, 0.04, 0.045), 0.25, 0.38)
    var lamp := _material(Color(0.88, 0.94, 1.0), 0.15, 0.18)
    var tail := _material(Color(0.72, 0.035, 0.025), 0.12, 0.22)

    var cabin_height := 0.68
    var body_length := 3.9
    var body_width := 1.82
    if body_style == "SPORT_SEDAN":
        cabin_height = 0.78
        body_length = 4.35
    elif body_style == "SUV":
        cabin_height = 1.05
        body_length = 4.1
        body_width = 1.95

    _box(self, "LowerBody", Vector3(body_width, 0.48, body_length), Vector3(0, 0.66, 0), paint)
    _box(self, "Hood", Vector3(body_width * 0.98, 0.22, body_length * 0.27), Vector3(0, 0.92, -1.32), paint)
    _box(self, "RearDeck", Vector3(body_width * 0.96, 0.2, body_length * 0.22), Vector3(0, 0.91, 1.42), paint)
    _box(self, "Cabin", Vector3(body_width * 0.78, cabin_height, body_length * 0.48), Vector3(0, 1.25 + cabin_height * 0.12, 0.08), glass)
    _box(self, "Roof", Vector3(body_width * 0.76, 0.10, body_length * 0.28), Vector3(0, 1.68 + cabin_height * 0.12, 0.08), paint)
    _box(self, "FrontBumper", Vector3(body_width * 0.96, 0.20, 0.18), Vector3(0, 0.48, -1.94), dark)
    _box(self, "RearBumper", Vector3(body_width * 0.96, 0.20, 0.18), Vector3(0, 0.48, 1.94), dark)
    _box(self, "FrontGrille", Vector3(0.62, 0.18, 0.035), Vector3(0, 0.72, -2.04), dark)
    _box(self, "HeadlightLeft", Vector3(0.38, 0.12, 0.045), Vector3(-0.61, 0.84, -1.96), lamp)
    _box(self, "HeadlightRight", Vector3(0.38, 0.12, 0.045), Vector3(0.61, 0.84, -1.96), lamp)
    _box(self, "TailLightLeft", Vector3(0.38, 0.13, 0.045), Vector3(-0.61, 0.83, 1.96), tail)
    _box(self, "TailLightRight", Vector3(0.38, 0.13, 0.045), Vector3(0.61, 0.83, 1.96), tail)

    for x in [-body_width * 0.53, body_width * 0.53]:
        for z in [-1.28, 1.28]:
            _wheel(self, Vector3(x, wheel_radius, z), rubber, alloy)
