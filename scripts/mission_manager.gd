extends Node
## Data-driven mission flow for the GCT vertical slice.
signal mission_started(mission_id: int, title: String)
signal objective_changed(mission_id: int, objective_index: int, objective_text: String)
signal mission_completed(mission_id: int, title: String)
signal mission_failed(mission_id: int, reason: String)

const DATA_PATH := "res://data/opening_missions.json"
var missions: Dictionary = {}
var active_mission_id := -1
var objective_index := 0

func _ready() -> void:
    _load_missions()

func _load_missions() -> void:
    if not FileAccess.file_exists(DATA_PATH):
        push_warning("GCT MissionManager: mission data file missing.")
        return
    var file := FileAccess.open(DATA_PATH, FileAccess.READ)
    if file == null:
        push_error("GCT MissionManager: cannot open mission data.")
        return
    var parsed: Variant = JSON.parse_string(file.get_as_text())
    file.close()
    if typeof(parsed) != TYPE_ARRAY:
        push_error("GCT MissionManager: mission data must be an array.")
        return
    missions.clear()
    for entry in parsed:
        if typeof(entry) == TYPE_DICTIONARY and entry.has("id"):
            missions[int(entry["id"])] = entry

func has_mission(mission_id: int) -> bool:
    return missions.has(mission_id)

func get_mission(mission_id: int) -> Dictionary:
    return missions.get(mission_id, {}).duplicate(true)

func start_mission(mission_id: int) -> bool:
    if not missions.has(mission_id):
        push_warning("GCT MissionManager: unknown mission %s." % mission_id)
        return false
    var completed: Array = SaveManager.current_data.get("completed_missions", [])
    if completed.has(mission_id):
        return false
    active_mission_id = mission_id
    objective_index = 0
    var mission: Dictionary = missions[mission_id]
    mission_started.emit(mission_id, str(mission.get("title", "Mission")))
    _emit_current_objective()
    return true

func complete_current_objective() -> bool:
    if active_mission_id < 0:
        return false
    var mission: Dictionary = missions.get(active_mission_id, {})
    var objectives: Array = mission.get("objectives", [])
    if objective_index >= objectives.size():
        return false
    objective_index += 1
    if objective_index >= objectives.size():
        _complete_active_mission()
    else:
        _emit_current_objective()
    return true

func fail_active_mission(reason: String = "Mission failed") -> void:
    if active_mission_id < 0:
        return
    var failed_id := active_mission_id
    active_mission_id = -1
    objective_index = 0
    mission_failed.emit(failed_id, reason)

func _emit_current_objective() -> void:
    var mission: Dictionary = missions.get(active_mission_id, {})
    var objectives: Array = mission.get("objectives", [])
    if objective_index < objectives.size():
        objective_changed.emit(active_mission_id, objective_index, str(objectives[objective_index]))

func _complete_active_mission() -> void:
    var finished_id := active_mission_id
    var mission: Dictionary = missions.get(finished_id, {})
    var title := str(mission.get("title", "Mission"))
    active_mission_id = -1
    objective_index = 0
    SaveManager.complete_mission(finished_id)
    mission_completed.emit(finished_id, title)
