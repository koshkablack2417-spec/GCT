extends RefCounted
## Builds a drivable RigidBody3D from a catalogue entry and a procedural GCT body style.

const VehicleCatalog = preload("res://scripts/vehicles/vehicle_catalog.gd")
const VehicleController = preload("res://scripts/car_controller.gd")
const ProceduralCar = preload("res://scripts/procedural_car.gd")

static func create_vehicle(vehicle_id: String) -> RigidBody3D:
    var data := VehicleCatalog.get_by_id(vehicle_id)
    if data.is_empty():
        push_warning("Unknown GCT vehicle id: " + vehicle_id)
        return null

    var style := _style_for(str(data.get("body", "coupe")))
    var dimensions := _dimensions_for(style)
    var vehicle := RigidBody3D.new()
    vehicle.name = str(data.get("name", "GCT Vehicle")).replace(" ", "")
    vehicle.set_script(VehicleController)
    vehicle.mass = float(data.get("mass_kg", 1500))
    vehicle.set("max_speed", float(data.get("max_speed_kmh", 180)) / 3.6)
    vehicle.set("engine_acceleration", clampf(float(data.get("acceleration", 8.0)) * 0.85, 5.0, 12.0))
    vehicle.set("steering_torque", clampf(float(data.get("handling", 7.0)) * 0.24, 1.2, 2.4))

    var collision := CollisionShape3D.new()
    collision.name = "CollisionShape3D"
    var box := BoxShape3D.new()
    box.size = dimensions
    collision.shape = box
    collision.position = Vector3(0, _collision_center_y(style), 0)
    vehicle.add_child(collision)

    var visual := Node3D.new()
    visual.name = "VisualModel"
    visual.set_script(ProceduralCar)
    visual.set("body_style", style)
    visual.set("paint_color", _paint_color(data))
    vehicle.add_child(visual)
    return vehicle

static func _style_for(body_type: String) -> String:
    match body_type:
        "coupe":
            return "COUPE"
        "mid_engine_coupe", "low_coupe":
            return "SUPERCAR"
        "sedan":
            return "SPORT_SEDAN"
        "luxury_sedan", "executive_sedan":
            return "LUXURY_SEDAN"
        "suv", "large_suv", "police_suv":
            return "SUV"
        "offroad_suv":
            return "OFFROAD"
        "hatchback":
            return "HATCHBACK"
        "convertible":
            return "CONVERTIBLE"
        "pickup":
            return "PICKUP"
        "panel_van", "taxi_van", "rescue_van":
            return "VAN"
        "minivan":
            return "MINIVAN"
        "estate":
            return "WAGON"
        "classic_coupe", "classic_sedan":
            return "CLASSIC"
        "taxi_sedan":
            return "TAXI"
        "police_sedan":
            return "POLICE"
        "city_bus":
            return "BUS"
        "box_truck":
            return "BOX_TRUCK"
        _:
            return "COUPE"

static func _dimensions_for(style: String) -> Vector3:
    match style:
        "SUV", "OFFROAD":
            return Vector3(2.05, 1.15, 4.3)
        "PICKUP":
            return Vector3(2.05, 1.0, 4.9)
        "VAN", "MINIVAN", "WAGON":
            return Vector3(2.0, 1.15, 4.9)
        "BUS":
            return Vector3(2.55, 2.0, 7.5)
        "BOX_TRUCK":
            return Vector3(2.45, 1.9, 6.4)
        "LUXURY_SEDAN":
            return Vector3(1.95, 0.95, 4.85)
        "SUPERCAR":
            return Vector3(2.0, 0.85, 4.3)
        "HATCHBACK":
            return Vector3(1.9, 0.9, 3.6)
        _:
            return Vector3(1.95, 0.9, 4.35)

static func _collision_center_y(style: String) -> float:
    if style == "BUS":
        return 1.08
    if style == "BOX_TRUCK":
        return 1.02
    if style == "SUV" or style == "OFFROAD" or style == "VAN" or style == "MINIVAN":
        return 0.82
    return 0.72

static func _paint_color(data: Dictionary) -> Color:
    var palette: Array = data.get("colors", [])
    var color_name := str(palette[0]) if not palette.is_empty() else "Coastal Blue"
    match color_name:
        "Pearl White", "White", "Arctic White", "Ivory":
            return Color(0.88, 0.89, 0.86)
        "Silver", "Slate", "Grey", "Graphite", "Charcoal":
            return Color(0.38, 0.43, 0.47)
        "Black", "Obsidian":
            return Color(0.025, 0.035, 0.045)
        "Sand", "Desert Tan", "Bronze", "Champagne":
            return Color(0.63, 0.48, 0.29)
        "Taxi Yellow":
            return Color(0.98, 0.68, 0.04)
        "Red", "Sunset Red", "Rosso", "Burgundy":
            return Color(0.58, 0.055, 0.045)
        "Forest Green", "Olive", "Green":
            return Color(0.12, 0.27, 0.15)
        _:
            return Color(0.08, 0.22, 0.38)
