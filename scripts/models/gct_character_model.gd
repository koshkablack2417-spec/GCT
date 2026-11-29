extends Node3D
## Stylized-realistic proportion blockout for original GCT characters.
## Replace materials and add a Skeleton3D/AnimationTree for production animation.
@export var outfit_color := Color(0.12, 0.16, 0.22)
@export var skin_color := Color(0.72, 0.52, 0.40)
@export var hair_color := Color(0.16, 0.11, 0.08)
@export var scale_factor := 1.0

func _ready() -> void:
    scale = Vector3.ONE * scale_factor
    _build()

func _mat(c: Color, rough := 0.72) -> StandardMaterial3D:
    var m := StandardMaterial3D.new()
    m.albedo_color = c
    m.roughness = rough
    return m

func _part(n: String, mesh: Mesh, p: Vector3, material: Material, parent: Node3D = self) -> MeshInstance3D:
    var i := MeshInstance3D.new()
    i.name = n
    i.mesh = mesh
    i.position = p
    i.material_override = material
    parent.add_child(i)
    return i

func _capsule(radius: float, height: float) -> CapsuleMesh:
    var m := CapsuleMesh.new()
    m.radius = radius
    m.height = height
    return m

func _build() -> void:
    var skin := _mat(skin_color)
    var clothes := _mat(outfit_color)
    var hair := _mat(hair_color)
    var shoes := _mat(Color(0.035, 0.04, 0.05))
    var body := _part("Torso", _capsule(0.29, 0.82), Vector3(0, 1.22, 0), clothes)
    body.scale = Vector3(1.0, 1.0, 0.62)
    _part("Head", _capsule(0.19, 0.43), Vector3(0, 1.91, 0), skin)
    var hair_mesh := SphereMesh.new()
    hair_mesh.radius = 0.205
    hair_mesh.height = 0.18
    _part("Hair", hair_mesh, Vector3(0, 2.08, -0.015), hair)
    for side in [-1.0, 1.0]:
        var arm := _part("Arm", _capsule(0.095, 0.67), Vector3(side * 0.39, 1.25, 0), clothes)
        arm.rotation.z = side * -0.10
        _part("Hand", _capsule(0.075, 0.16), Vector3(side * 0.40, 0.84, 0), skin)
        _part("Leg", _capsule(0.12, 0.78), Vector3(side * 0.15, 0.48, 0), clothes)
        _part("Shoe", _capsule(0.105, 0.22), Vector3(side * 0.15, 0.10, -0.055), shoes)
