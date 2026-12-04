extends Control

@onready var died_ui := $DiedUi as Control
@onready var player := get_tree().current_scene.get_node("Player") as Player

func _process(_delta: float) -> void:
	died_ui.visible = player.dead
