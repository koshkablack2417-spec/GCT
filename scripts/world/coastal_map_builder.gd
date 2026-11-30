extends Node3D
## Procedural first-district blockout for GRAND COAST.
## All meshes are placeholders to be replaced by authored Blender assets.

const TrafficScript = preload("res://scripts/world/traffic_car.gd")
const PedestrianScript = preload("res://scripts/world/pedestrian_walker.gd")
const SharkScript = preload("res://scripts/world/shark_swimmer.gd")
const VehicleFactory = preload("res://scripts/vehicles/vehicle_factory.gd")

func _ready() -> void:
    _build_land()
    _build_town()
    _build_beach_and_sea()
    _build_palms()
    _spawn_drivable_vehicle()
    _spawn_traffic()
    _spawn_pedestrians()
    _spawn_marine_life()

func _mat(color: Color, roughness: float = 0.8, metallic: float = 0.0) -> StandardMaterial3D:
    var material := StandardMaterial3D.new()
    material.albedo_color = color
    material.roughness = roughness
    material.metallic = metallic
    return material

func _box(parent: Node3D, node_name: String, size: Vector3, pos: Vector3, material: Material, collision: bool = false) -> Node3D:
    var holder: Node3D
    if collision:
        var body := StaticBody3D.new()
        body.name = node_name
        parent.add_child(body)
        holder = body
        var shape_node := CollisionShape3D.new()
        var shape := BoxShape3D.new()
        shape.size = size
        shape_node.shape = shape
        shape_node.position = pos
        body.add_child(shape_node)
    else:
        holder = Node3D.new()
        holder.name = node_name
        parent.add_child(holder)
    var mesh_instance := MeshInstance3D.new()
    var mesh := BoxMesh.new()
    mesh.size = size
    mesh_instance.mesh = mesh
    mesh_instance.position = pos
    mesh_instance.material_override = material
    holder.add_child(mesh_instance)
    return holder

func _plane(parent: Node3D, node_name: String, size: Vector2, pos: Vector3, material: Material) -> void:
    var mesh_instance := MeshInstance3D.new()
    mesh_instance.name = node_name
    var mesh := PlaneMesh.new()
    mesh.size = size
    mesh_instance.mesh = mesh
    mesh_instance.position = pos
    mesh_instance.material_override = material
    parent.add_child(mesh_instance)

func _build_land() -> void:
    var ground := StaticBody3D.new()
    ground.name = "TownGround"
    add_child(ground)
    var plane := PlaneMesh.new()
    plane.size = Vector2(180, 100)
    var ground_mesh := MeshInstance3D.new()
    ground_mesh.mesh = plane
    ground_mesh.position = Vector3(0, -0.22, -10)
    ground_mesh.material_override = _mat(Color(0.42, 0.48, 0.31))
    ground.add_child(ground_mesh)
    var collision := CollisionShape3D.new()
    var shape := BoxShape3D.new()
    shape.size = Vector3(180, 0.5, 100)
    collision.shape = shape
    collision.position = Vector3(0, -0.25, -10)
    ground.add_child(collision)

func _build_town() -> void:
    var asphalt := _mat(Color(0.105, 0.12, 0.13), 0.96)
    var concrete := _mat(Color(0.58, 0.57, 0.52))
    var wall_a := _mat(Color(0.83, 0.75, 0.61))
    var wall_b := _mat(Color(0.79, 0.82, 0.78))
    var roof := _mat(Color(0.43, 0.23, 0.17))
    var glass := _mat(Color(0.09, 0.24, 0.31), 0.16, 0.3)
    _plane(self, "MainRoad", Vector2(160, 8), Vector3(0, 0.015, 13), asphalt)
    _plane(self, "NorthSidewalk", Vector2(160, 2.2), Vector3(0, 0.04, 7.8), concrete)
    _plane(self, "SouthSidewalk", Vector2(160, 2.2), Vector3(0, 0.04, 18.2), concrete)
    for x in range(-72, 73, 12):
        _box(self, "RoadMarking", Vector3(4.0, 0.025, 0.14), Vector3(float(x), 0.04, 13), _mat(Color(0.92, 0.88, 0.72)))
    var index := 0
    for x in [-60.0, -42.0, -24.0, -6.0, 12.0, 30.0, 48.0, 66.0]:
        var wall: Material = wall_a if index % 2 == 0 else wall_b
        _make_building("ApartmentBlock_%02d" % index, Vector3(x, 0, -32), Vector3(11, 9 + float(index % 3), 12), wall, roof, glass)
        index += 1
    _make_building("CornerShop", Vector3(-42, 0, 29), Vector3(12, 5.5, 9), _mat(Color(0.78, 0.69, 0.53)), roof, glass)
    _make_building("CoastalCafe", Vector3(34, 0, 29), Vector3(14, 5.0, 9), _mat(Color(0.88, 0.82, 0.69)), roof, glass)
    _box(self, "Promenade", Vector3(160, 0.22, 3.0), Vector3(0, 0.08, 39), concrete, true)

func _make_building(building_name: String, center: Vector3, dimensions: Vector3, wall: Material, roof: Material, glass: Material) -> void:
    _box(self, building_name, dimensions, center + Vector3(0, dimensions.y * 0.5, 0), wall, true)
    _box(self, building_name + "_Roof", Vector3(dimensions.x + 0.5, 0.35, dimensions.z + 0.5), center + Vector3(0, dimensions.y + 0.18, 0), roof)
    var window_y := center.y + dimensions.y * 0.62
    for side in [-1.0, 1.0]:
        for offset in [-dimensions.x * 0.28, 0.0, dimensions.x * 0.28]:
            _box(self, building_name + "_Window", Vector3(1.5, 1.4, 0.08), Vector3(center.x + offset, window_y, center.z + side * (dimensions.z * 0.5 + 0.05)), glass)

func _build_beach_and_sea() -> void:
    var sand := _mat(Color(0.78, 0.68, 0.48))
    var water := StandardMaterial3D.new()
    water.albedo_color = Color(0.025, 0.34, 0.48, 0.78)
    water.roughness = 0.18
    water.metallic = 0.08
    water.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
    water.shading_mode = BaseMaterial3D.SHADING_PER_PIXEL
    var beach_body := StaticBody3D.new()
    beach_body.name = "BeachSandCollision"
    add_child(beach_body)
    var beach_shape_node := CollisionShape3D.new()
    var beach_shape := BoxShape3D.new()
    beach_shape.size = Vector3(180, 0.3, 16)
    beach_shape_node.shape = beach_shape
    beach_shape_node.position = Vector3(0, -0.15, 47)
    beach_body.add_child(beach_shape_node)
    var beach_mesh := MeshInstance3D.new()
    var beach_plane := PlaneMesh.new()
    beach_plane.size = Vector2(180, 16)
    beach_mesh.mesh = beach_plane
    beach_mesh.position = Vector3(0, -0.02, 47)
    beach_mesh.material_override = sand
    beach_body.add_child(beach_mesh)
    _plane(self, "SeaSurface", Vector2(180, 100), Vector3(0, 0.08, 105), water)
    var sea_zone := Area3D.new()
    sea_zone.name = "SwimZone"
    sea_zone.add_to_group("swim_zone")
    sea_zone.position = Vector3(0, -0.55, 105)
    sea_zone.collision_layer = 0
    sea_zone.collision_mask = 1
    sea_zone.monitoring = true
    var sea_shape := CollisionShape3D.new()
    var volume := BoxShape3D.new()
    volume.size = Vector3(180, 2.8, 100)
    sea_shape.shape = volume
    sea_zone.add_child(sea_shape)
    add_child(sea_zone)
    _box(self, "BeachLifeguardTower", Vector3(2.2, 2.5, 2.2), Vector3(-24, 1.25, 45), _mat(Color(0.88, 0.86, 0.78)), true)
    _box(self, "PierDeck", Vector3(4, 0.35, 18), Vector3(42, 0.3, 58), _mat(Color(0.38, 0.29, 0.2)), true)

func _build_palms() -> void:
    var trunk_mat := _mat(Color(0.38, 0.25, 0.13))
    var leaf_mat := _mat(Color(0.12, 0.32, 0.17))
    for x in range(-70, 71, 14):
        var trunk := MeshInstance3D.new()
        var cylinder := CylinderMesh.new()
        cylinder.top_radius = 0.22
        cylinder.bottom_radius = 0.34
        cylinder.height = 5.0
        trunk.mesh = cylinder
        trunk.position = Vector3(float(x), 2.5, 36)
        trunk.material_override = trunk_mat
        add_child(trunk)
        for angle in range(0, 360, 60):
            var leaf := MeshInstance3D.new()
            var leaf_mesh := BoxMesh.new()
            leaf_mesh.size = Vector3(0.28, 0.12, 3.0)
            leaf.mesh = leaf_mesh
            leaf.position = Vector3(float(x) + sin(deg_to_rad(angle)) * 1.1, 4.7, 36 + cos(deg_to_rad(angle)) * 1.1)
            leaf.rotation_degrees.y = float(angle)
            leaf.rotation_degrees.x = -12
            leaf.material_override = leaf_mat
            add_child(leaf)

func _spawn_drivable_vehicle() -> void:
    var showroom_vehicles := [
        {"id": "gct_coupe_s1", "position": Vector3(-3.0, -0.25, 3.2), "rotation": PI / 2.0},
        {"id": "gct_sport_sedan_s1", "position": Vector3(-72.0, -0.25, 23.0), "rotation": 0.0},
        {"id": "gct_terra_suv_s1", "position": Vector3(-66.5, -0.25, 23.0), "rotation": 0.0},
        {"id": "gct_vista_hatch", "position": Vector3(-61.0, -0.25, 23.0), "rotation": 0.0},
        {"id": "gct_ranger_pickup", "position": Vector3(-55.5, -0.25, 23.0), "rotation": 0.0},
        {"id": "gct_taxi_sedan", "position": Vector3(58.0, -0.25, 25.0), "rotation": PI},
        {"id": "gct_courier_van", "position": Vector3(64.0, -0.25, 25.0), "rotation": PI}
    ]
    for spec in showroom_vehicles:
        var vehicle := VehicleFactory.create_vehicle(str(spec["id"]))
        if vehicle == null:
            continue
        vehicle.name = "PlayerCar_" + str(spec["id"])
        add_child(vehicle)
        vehicle.position = spec["position"]
        vehicle.rotation.y = float(spec["rotation"])

func _spawn_traffic() -> void:
    for i in range(5):
        var car := _make_traffic_car(i)
        car.set_script(TrafficScript)
        car.set("travel_speed", 5.0 + float(i) * 0.7)
        car.set("min_x", -76.0)
        car.set("max_x", 76.0)
        car.position = Vector3(-65.0 + float(i) * 27.0, 0.1, 11.2 if i % 2 == 0 else 14.8)
        car.set("travel_direction", 1.0 if i % 2 == 0 else -1.0)

func _make_traffic_car(index: int) -> Node3D:
    var car := Node3D.new()
    car.name = "TrafficVehicle_%02d" % index
    add_child(car)
    var colors := [Color(0.68, 0.12, 0.08), Color(0.08, 0.18, 0.34), Color(0.78, 0.76, 0.68), Color(0.12, 0.13, 0.14), Color(0.48, 0.5, 0.46)]
    _box(car, "Body", Vector3(1.9, 0.62, 3.8), Vector3(0, 0.72, 0), _mat(colors[index % colors.size()], 0.3, 0.5))
    _box(car, "Cabin", Vector3(1.45, 0.68, 1.85), Vector3(0, 1.28, 0.05), _mat(Color(0.08, 0.15, 0.18), 0.12, 0.25))
    var tire_mat := _mat(Color(0.025, 0.025, 0.027))
    for x in [-0.92, 0.92]:
        for z in [-1.2, 1.2]:
            var wheel := MeshInstance3D.new()
            var wheel_mesh := CylinderMesh.new()
            wheel_mesh.top_radius = 0.36
            wheel_mesh.bottom_radius = 0.36
            wheel_mesh.height = 0.2
            wheel.mesh = wheel_mesh
            wheel.rotation_degrees.z = 90
            wheel.position = Vector3(x, 0.38, z)
            wheel.material_override = tire_mat
            car.add_child(wheel)
    _add_license_plate(car, "GCT %04d" % (2047 + index * 137), Vector3(0, 0.73, -1.94), 0.0)
    _add_license_plate(car, "GCT %04d" % (2047 + index * 137), Vector3(0, 0.73, 1.94), PI)
    return car

func _add_license_plate(parent: Node3D, registration: String, plate_position: Vector3, y_rotation: float) -> void:
    var plate := MeshInstance3D.new()
    var plate_mesh := BoxMesh.new()
    plate_mesh.size = Vector3(0.82, 0.22, 0.035)
    plate.mesh = plate_mesh
    plate.position = plate_position
    plate.rotation.y = y_rotation
    plate.material_override = _mat(Color(0.96, 0.96, 0.92), 0.55)
    parent.add_child(plate)

    var characters := Label3D.new()
    characters.text = registration
    characters.font_size = 28
    characters.pixel_size = 0.0035
    characters.modulate = Color(0.015, 0.015, 0.018)
    characters.position = plate_position + Vector3(0, 0, -0.021 if y_rotation == 0.0 else 0.021)
    characters.rotation.y = y_rotation
    characters.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    characters.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
    parent.add_child(characters)

func _spawn_pedestrians() -> void:
    for i in range(8):
        var pedestrian := Node3D.new()
        pedestrian.name = "Pedestrian_%02d" % i
        var body := MeshInstance3D.new()
        var capsule := CapsuleMesh.new()
        capsule.radius = 0.32
        capsule.height = 1.65
        body.mesh = capsule
        body.position.y = 0.83
        body.material_override = _mat(Color(0.18 + float(i) * 0.07, 0.28, 0.48 - float(i) * 0.025))
        pedestrian.add_child(body)
        add_child(pedestrian)
        pedestrian.set_script(PedestrianScript)
        pedestrian.set("walk_speed", 1.0 + float(i % 3) * 0.25)
        pedestrian.set("min_x", -72.0)
        pedestrian.set("max_x", 72.0)
        pedestrian.position = Vector3(-65.0 + float(i) * 18.0, 0, 8.6 if i % 2 == 0 else 17.4)

func _spawn_marine_life() -> void:
    var shark := Node3D.new()
    shark.name = "AmbientShark"
    shark.set_script(SharkScript)
    shark.position = Vector3(-5, -1.5, 92)
    add_child(shark)
