extends Node
## Local save system for the GCT prototype.

const SAVE_PATH := "user://grand_coast_save.json"
const SAVE_VERSION := 1
var current_data: Dictionary = {
    "save_version": SAVE_VERSION, "new_game_started": false,
    "current_mission_id": 1, "completed_missions": [],
    "unlocked_characters": ["konstantin", "miroslava"],
    "active_character": "konstantin",
    "player_position": {"x": 0.0, "y": 1.0, "z": 0.0},
    "money": 500, "game_day": 1, "game_time_minutes": 480
}

func has_save() -> bool:
    return FileAccess.file_exists(SAVE_PATH)

func save_game() -> bool:
    current_data["save_version"] = SAVE_VERSION
    var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
    if file == null:
        push_error("GCT: Could not open save file for writing.")
        return false
    file.store_string(JSON.stringify(current_data, "\t"))
    file.close()
    return true

func load_game() -> bool:
    if not has_save():
        return false
    var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
    if file == null:
        return false
    var parsed: Variant = JSON.parse_string(file.get_as_text())
    file.close()
    if typeof(parsed) != TYPE_DICTIONARY:
        push_error("GCT: Save file is invalid.")
        return false
    if int(parsed.get("save_version", 0)) > SAVE_VERSION:
        push_error("GCT: Save file is from a newer game version.")
        return false
    current_data = parsed
    return true

func start_new_game() -> void:
    current_data = {
        "save_version": SAVE_VERSION, "new_game_started": true,
        "current_mission_id": 1, "completed_missions": [],
        "unlocked_characters": ["konstantin", "miroslava"],
        "active_character": "konstantin",
        "player_position": {"x": 0.0, "y": 1.0, "z": 0.0},
        "money": 500, "game_day": 1, "game_time_minutes": 480
    }
    save_game()

func complete_mission(mission_id: int) -> void:
    var completed: Array = current_data.get("completed_missions", [])
    if not completed.has(mission_id):
        completed.append(mission_id)
    current_data["completed_missions"] = completed
    current_data["current_mission_id"] = mission_id + 1
    save_game()
