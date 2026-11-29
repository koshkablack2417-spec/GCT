extends Node3D
## Fictionalized playable school campus inspired by the documented stepped-site layout.
## This is an original game reconstruction, not a measured replica of CEIP Syalis.
@export var include_interior_blockout := true

func _ready() -> void:
    _build()

func _mat(c: Color, rough := 0.8) -> StandardMaterial3D:
    var m := StandardMaterial3D.new()
    m.albedo_color = c
    m.roughness = rough
    return m

func _box(n: String, size: Vector3, pos: Vector3, mat: Material, parent: Node3D = self) -> void:
    var mesh := BoxMesh.new()
    mesh.size = size
    var inst := MeshInstance3D.new()
    inst.name = n
    inst.mesh = mesh
    inst.position = pos
    inst.material_override = mat
    parent.add_child(inst)

func _build() -> void:
    var wall := _mat(Color(0.83, 0.81, 0.74))
    var accent := _mat(Color(0.90, 0.43, 0.18))
    var glass := _mat(Color(0.12, 0.25, 0.31), 0.2)
    var floor := _mat(Color(0.45, 0.46, 0.43))
    var green := _mat(Color(0.18, 0.34, 0.20))
    # Three stepped wings follow the sloping-site concept.
    _box("LowerInfantilWing", Vector3(25, 3.2, 13), Vector3(-12, 1.6, 12), wall)
    _box("MainSchoolWing", Vector3(31, 6.4, 14), Vector3(5, 3.2, 0), wall)
    _box("UpperClassroomWing", Vector3(27, 3.2, 12), Vector3(15, 8.0, -13), wall)
    _box("MainEntranceAccent", Vector3(5.5, 3.4, 0.35), Vector3(5, 1.8, -7.2), accent)
    _box("SchoolYard", Vector3(42, 0.18, 28), Vector3(3, 0.1, 17), floor)
    _box("PlaygroundGreen", Vector3(15, 0.2, 9), Vector3(-15, 0.18, 18), green)
    # Exterior window bands on main and upper wings.
    for x in range(-8, 20, 4):
        _box("MainWindow", Vector3(1.8, 1.25, 0.12), Vector3(x, 2.0, -7.12), glass)
        _box("UpperWindow", Vector3(1.8, 1.25, 0.12), Vector3(x, 8.0, -19.12), glass)
    if include_interior_blockout:
        var rooms := Node3D.new()
        rooms.name = "InteriorBlockout"
        add_child(rooms)
        _box("ComedorFloor", Vector3(10, 0.15, 8), Vector3(-4, 0.25, 1), floor, rooms)
        _box("LibraryFloor", Vector3(8, 0.15, 7), Vector3(8, 0.25, 1), floor, rooms)
        _box("GymFloor", Vector3(14, 0.15, 10), Vector3(5, 0.25, 13), floor, rooms)
        _box("ClassroomFloor4A", Vector3(7, 0.15, 6), Vector3(13, 6.55, -13), floor, rooms)
        _box("ClassroomFloor4B", Vector3(7, 0.15, 6), Vector3(21, 6.55, -13), floor, rooms)
