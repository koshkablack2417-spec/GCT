extends Node3D
## Modular Mediterranean building blockout. Dimensions and facade colors are editable.
@export var floors := 2
@export var width := 12.0
@export var depth := 9.0
@export var floor_height := 3.2
@export var facade_color := Color(0.82, 0.76, 0.65)
@export var window_rows := 2
@export var shopfront := false

func _ready() -> void:
    _build()

func _material(c: Color, rough := 0.82) -> StandardMaterial3D:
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

func _build() -> void:
    var wall := _material(facade_color)
    var glass := _material(Color(0.10, 0.20, 0.25), 0.22)
    var trim := _material(Color(0.92, 0.88, 0.78))
    var dark := _material(Color(0.12, 0.13, 0.14))
    var total_h := floors * floor_height
    _box("MainStructure", Vector3(width, total_h, depth), Vector3(0, total_h * 0.5, 0), wall)
    _box("RoofSlab", Vector3(width + 0.35, 0.22, depth + 0.35), Vector3(0, total_h + 0.11, 0), trim)
    var cols := max(2, int(width / 2.8))
    for f in range(floors):
        var y := 1.45 + f * floor_height
        for c in range(cols):
            var x := -width * 0.5 + (float(c) + 0.5) * width / cols
            if shopfront and f == 0:
                _box("ShopWindow", Vector3(width / cols * 0.72, 2.0, 0.08), Vector3(x, 1.45, -depth * 0.5 - 0.05), glass)
            else:
                _box("Window", Vector3(1.05, 1.35, 0.08), Vector3(x, y, -depth * 0.5 - 0.05), glass)
                _box("WindowSill", Vector3(1.18, 0.09, 0.16), Vector3(x, y - 0.72, -depth * 0.5 - 0.08), trim)
    _box("EntranceDoor", Vector3(1.25, 2.25, 0.10), Vector3(0, 1.15, -depth * 0.5 - 0.08), dark)
