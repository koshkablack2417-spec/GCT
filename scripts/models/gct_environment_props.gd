extends Node3D
## Reusable low-poly prop kit: street lamp, bench, classroom desk and cafeteria table.
@export_enum("STREET_LAMP", "BENCH", "SCHOOL_DESK", "CAFETERIA_TABLE") var prop_type := "SCHOOL_DESK"

func _ready() -> void:
    match prop_type:
        "STREET_LAMP": _street_lamp()
        "BENCH": _bench()
        "SCHOOL_DESK": _desk()
        "CAFETERIA_TABLE": _cafeteria_table()

func _mat(c: Color, rough := 0.75) -> StandardMaterial3D:
    var m := StandardMaterial3D.new()
    m.albedo_color = c
    m.roughness = rough
    return m

func _box(n: String, size: Vector3, pos: Vector3, mat: Material) -> void:
    var mesh := BoxMesh.new()
    mesh.size = size
    var inst := MeshInstance3D.new()
    inst.name = n
    inst.mesh = mesh
    inst.position = pos
    inst.material_override = mat
    add_child(inst)

func _cylinder(n: String, radius: float, height: float, pos: Vector3, mat: Material) -> void:
    var mesh := CylinderMesh.new()
    mesh.top_radius = radius
    mesh.bottom_radius = radius
    mesh.height = height
    var inst := MeshInstance3D.new()
    inst.name = n
    inst.mesh = mesh
    inst.position = pos
    inst.material_override = mat
    add_child(inst)

func _street_lamp() -> void:
    var metal := _mat(Color(0.10, 0.12, 0.14), 0.35)
    var light := _mat(Color(1.0, 0.82, 0.55), 0.25)
    _cylinder("Pole", 0.075, 5.2, Vector3(0, 2.6, 0), metal)
    _box("Arm", Vector3(0.9, 0.08, 0.08), Vector3(0.38, 5.05, 0), metal)
    _box("LampHousing", Vector3(0.42, 0.16, 0.28), Vector3(0.78, 4.98, 0), light)

func _bench() -> void:
    var wood := _mat(Color(0.38, 0.23, 0.13))
    var metal := _mat(Color(0.12, 0.14, 0.16), 0.35)
    _box("Seat", Vector3(1.8, 0.12, 0.48), Vector3(0, 0.55, 0), wood)
    _box("Back", Vector3(1.8, 0.48, 0.12), Vector3(0, 0.88, 0.2), wood)
    for x in [-0.68, 0.68]:
        _box("Leg", Vector3(0.10, 0.55, 0.42), Vector3(x, 0.28, 0), metal)

func _desk() -> void:
    var top := _mat(Color(0.66, 0.52, 0.34))
    var metal := _mat(Color(0.18, 0.20, 0.22), 0.4)
    _box("DeskTop", Vector3(1.1, 0.09, 0.65), Vector3(0, 0.78, 0), top)
    for x in [-0.43, 0.43]:
        for z in [-0.23, 0.23]:
            _box("DeskLeg", Vector3(0.055, 0.76, 0.055), Vector3(x, 0.38, z), metal)

func _cafeteria_table() -> void:
    var top := _mat(Color(0.72, 0.72, 0.68))
    var metal := _mat(Color(0.18, 0.20, 0.22), 0.4)
    _box("TableTop", Vector3(2.2, 0.12, 0.9), Vector3(0, 0.78, 0), top)
    for x in [-0.88, 0.88]:
        _box("TableLeg", Vector3(0.08, 0.76, 0.08), Vector3(x, 0.38, 0), metal)
