extends Control
@onready var continue_button: Button = $Panel/Buttons/Continue
@onready var status_label: Label = $Panel/Status

func _ready() -> void:
    continue_button.disabled = not SaveManager.has_save()
    status_label.text = "SAVE FOUND" if SaveManager.has_save() else "NO SAVE DATA"
    $Panel/Buttons/NewGame.pressed.connect(_on_new_game)
    continue_button.pressed.connect(_on_continue)
    $Panel/Buttons/Quit.pressed.connect(func(): get_tree().quit())

func _on_new_game() -> void:
    SaveManager.start_new_game()
    get_tree().change_scene_to_file("res://scenes/intro_mission.tscn")

func _on_continue() -> void:
    if SaveManager.load_game():
        get_tree().change_scene_to_file("res://scenes/main.tscn")
    else:
        status_label.text = "SAVE COULD NOT BE LOADED"
