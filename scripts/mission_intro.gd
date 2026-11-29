extends Control
@onready var objective_label: Label = $Panel/Objective
var stage := 0
var stages := [
    "08:00 — A quiet morning in Los Pacos. Konstantin receives an unexpected call.",
    "A friend asks for help with an urgent fictional situation. The story is cinematic and original.",
    "Drive to the marked meeting point. Follow the GPS and stay with the story characters.",
    "A dramatic off-screen incident creates urgency. The player completes a timed driving sequence.",
    "MISSION COMPLETE — Welcome to GRAND COAST. Your free-roam story begins."
]

func _ready() -> void:
    objective_label.text = stages[stage]
    $Panel/Continue.pressed.connect(_next_stage)

func _next_stage() -> void:
    stage += 1
    if stage >= stages.size():
        SaveManager.complete_mission(1)
        get_tree().change_scene_to_file("res://scenes/main.tscn")
        return
    objective_label.text = stages[stage]
