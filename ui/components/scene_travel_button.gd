class_name SceneTravelButton
extends Button

@export var scene_path: String

@onready var mouse_click_sound_stream = $AudioStreamPlayer as AudioStreamPlayer

func _on_button_down():
	mouse_click_sound_stream.play(0)
	get_tree().change_scene_to_file(scene_path)
    
func _ready() -> void:
	button_down.connect(_on_button_down)