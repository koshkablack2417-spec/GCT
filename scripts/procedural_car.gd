extends Node3D
## Procedural original GCT vehicle blockout. Replace with authored Blender assets over time.

@export_enum("COUPE", "SPORT_SEDAN", "SUV", "HATCHBACK", "CONVERTIBLE", "SUPERCAR", "LUXURY_SEDAN", "OFFROAD", "PICKUP", "VAN", "MINIVAN", "WAGON", "CLASSIC", "TAXI", "POLICE", "BUS", "BOX_TRUCK") var body_style: String = "COUPE"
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
    var glass := _material(Color(0.035, 0.075, 0.10, 0.82), 0.35, 0.12)
    var rubber := _material(Color(0.018, 0.02, 0.023), 0.05, 0.88)
    var alloy := _material(Color(0.58, 0.62, 0.66), 0.85, 0.22)
    var dark := _material(Color(0.035, 0.04, 0.045), 0.25, 0.38)
    var lamp := _material(Color(0.88, 0.94, 1.0), 0.15, 0.18)
    var tail := _material(Color(0.72, 0.035, 0.025), 0.12, 0.22)
    var paint := _material(paint_color, 0.72, 0.24)

    var cabin_height := 0.68
    var body_length := 3.9
    var body_width := 1.82
    var lower_body_height := 0.48
    var cabin_length_ratio := 0.48
    var cabin_offset_z := 0.08
    var roof_visible := true

    match body_style:
        "SPORT_SEDAN":
            cabin_height = 0.78
            body_length = 4.35
        "SUV":
            cabin_height = 1.05
            body_length = 4.1
            body_width = 1.95
        "HATCHBACK":
            cabin_height = 0.72
            body_length = 3.6
            cabin_length_ratio = 0.56
        "CONVERTIBLE":
            cabin_height = 0.56
            body_length = 4.0
            roof_visible = false
        "SUPERCAR":
            cabin_height = 0.5
            body_length = 4.3
            body_width = 1.98
        "LUXURY_SEDAN":
            cabin_height = 0.84
            body_length = 4.85
            body_width = 1.9
        "OFFROAD":
            cabin_height = 0.98
            body_length = 4.25
            body_width = 2.0
        "PICKUP":
            cabin_height = 0.72
            body_length = 4.9
            body_width = 1.95
            cabin_length_ratio = 0.38
            cabin_offset_z = -0.55
        "VAN":
            cabin_height = 1.18
            body_length = 4.9
            body_width = 1.95
            cabin_length_ratio = 0.78
        "MINIVAN":
            cabin_height = 1.02
            body_length = 4.7
            body_width = 1.95
            cabin_length_ratio = 0.68
        "WAGON":
            cabin_height = 0.8
            body_length = 4.7
            body_width = 1.86
            cabin_length_ratio = 0.62
        "CLASSIC":
            cabin_height = 0.62
            body_length = 4.0
            body_width = 1.8
        "TAXI":
            cabin_height = 0.78
            body_length = 4.35
        "POLICE":
            cabin_height = 0.78
            body_length = 4.45
        "BUS":
            cabin_height = 1.48
            body_length = 7.5
            body_width = 2.45
            lower_body_height = 0.72
            cabin_length_ratio = 0.86
            wheel_radius = 0.46
        "BOX_TRUCK":
            cabin_height = 0.98
            body_length = 6.4
            body_width = 2.35
            lower_body_height = 0.7
            cabin_length_ratio = 0.32
            cabin_offset_z = -2.0
            wheel_radius = 0.44

    var front_z := -body_length * 0.5
    var rear_z := body_length * 0.5
    _box(self, "LowerBody", Vector3(body_width, lower_body_height, body_length), Vector3(0, 0.42 + lower_body_height * 0.5, 0), paint)
    _box(self, "Hood", Vector3(body_width * 0.98, 0.22, body_length * 0.27), Vector3(0, 0.92, front_z + body_length * 0.18), paint)
    _box(self, "RearDeck", Vector3(body_width * 0.96, 0.2, body_length * 0.22), Vector3(0, 0.91, rear_z - body_length * 0.17), paint)

    var cabin_size := Vector3(body_width * 0.78, cabin_height, body_length * cabin_length_ratio)
    var cabin_y := 1.25 + cabin_height * 0.12
    _box(self, "Cabin", cabin_size, Vector3(0, cabin_y, cabin_offset_z), glass)
    if roof_visible:
        _box(self, "Roof", Vector3(body_width * 0.76, 0.10, body_length * cabin_length_ratio * 0.82), Vector3(0, 1.68 + cabin_height * 0.12, cabin_offset_z), paint)

    _box(self, "FrontBumper", Vector3(body_width * 0.96, 0.20, 0.18), Vector3(0, 0.48, front_z), dark)
    _box(self, "RearBumper", Vector3(body_width * 0.96, 0.20, 0.18), Vector3(0, 0.48, rear_z), dark)
    _box(self, "FrontGrille", Vector3(0.62, 0.18, 0.035), Vector3(0, 0.72, front_z - 0.035), dark)
    _box(self, "HeadlightLeft", Vector3(0.38, 0.12, 0.045), Vector3(-body_width * 0.31, 0.84, front_z + 0.02), lamp)
    _box(self, "HeadlightRight", Vector3(0.38, 0.12, 0.045), Vector3(body_width * 0.31, 0.84, front_z + 0.02), lamp)
    _box(self, "TailLightLeft", Vector3(0.38, 0.13, 0.045), Vector3(-body_width * 0.31, 0.83, rear_z - 0.02), tail)
    _box(self, "TailLightRight", Vector3(0.38, 0.13, 0.045), Vector3(body_width * 0.31, 0.83, rear_z - 0.02), tail)

    if body_style == "PICKUP":
        _box(self, "CargoBedFloor", Vector3(body_width * 0.82, 0.14, body_length * 0.27), Vector3(0, 0.94, body_length * 0.27), dark)
        _box(self, "CargoBedLeftRail", Vector3(0.10, 0.42, body_length * 0.30), Vector3(-body_width * 0.40, 1.12, body_length * 0.27), paint)
        _box(self, "CargoBedRightRail", Vector3(0.10, 0.42, body_length * 0.30), Vector3(body_width * 0.40, 1.12, body_length * 0.27), paint)
        _box(self, "CargoBedTailgate", Vector3(body_width * 0.82, 0.42, 0.10), Vector3(0, 1.12, rear_z - 0.18), paint)
    elif body_style == "BOX_TRUCK":
        _box(self, "CargoBox", Vector3(body_width * 0.88, 1.65, body_length * 0.57), Vector3(0, 1.55, body_length * 0.16), paint)

    if body_style == "TAXI":
        _box(self, "TaxiRoofSign", Vector3(0.62, 0.18, 0.28), Vector3(0, 2.02, 0.05), _material(Color(1.0, 0.68, 0.06), 0.1, 0.35))
    elif body_style == "POLICE":
        _box(self, "ServiceLightbar", Vector3(0.88, 0.12, 0.22), Vector3(0, 2.04, 0.05), _material(Color(0.08, 0.28, 0.92), 0.1, 0.22))

    var wheel_positions: Array[float] = [-body_length * 0.33, body_length * 0.33]
    if body_style == "BUS" or body_style == "BOX_TRUCK":
        wheel_positions = [-body_length * 0.34, 0.0, body_length * 0.34]
    for x in [-body_width * 0.53, body_width * 0.53]:
        for z in wheel_positions:
            _wheel(self, Vector3(x, wheel_radius, z), rubber, alloy)
