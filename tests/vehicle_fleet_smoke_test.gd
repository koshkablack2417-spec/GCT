extends SceneTree
## Headless smoke test for every catalogue entry and procedural vehicle style.
## Run: godot --headless --path . --script res://tests/vehicle_fleet_smoke_test.gd

const VehicleCatalog = preload("res://scripts/vehicles/vehicle_catalog.gd")
const VehicleFactory = preload("res://scripts/vehicles/vehicle_factory.gd")

func _initialize() -> void:
    call_deferred("_run_tests")

func _run_tests() -> void:
    var test_world := Node3D.new()
    root.add_child(test_world)

    var entries: Array = VehicleCatalog.get_all()
    assert(entries.size() == 24, "Expected 24 catalogue entries.")

    var seen_ids: Dictionary = {}
    for entry in entries:
        var vehicle_id := str(entry.get("id", ""))
        assert(not vehicle_id.is_empty(), "A catalogue entry has no id.")
        assert(not seen_ids.has(vehicle_id), "Duplicate vehicle id: " + vehicle_id)
        seen_ids[vehicle_id] = true

        var vehicle := VehicleFactory.create_vehicle(vehicle_id)
        assert(vehicle != null, "Factory returned null for " + vehicle_id)
        test_world.add_child(vehicle)
        await process_frame

        assert(vehicle.is_in_group("drivable_vehicle"), "Vehicle was not registered: " + vehicle_id)
        assert(vehicle.has_method("set_player_driving"), "Vehicle controller is missing: " + vehicle_id)
        var visual := vehicle.get_node_or_null("VisualModel") as Node3D
        assert(visual != null, "Visual model is missing: " + vehicle_id)
        assert(visual.get_child_count() > 0, "Procedural mesh was not generated: " + vehicle_id)

        vehicle.queue_free()
        await process_frame

    test_world.queue_free()
    print("GCT vehicle fleet smoke test passed: %d unique vehicles." % seen_ids.size())
    quit(0)
