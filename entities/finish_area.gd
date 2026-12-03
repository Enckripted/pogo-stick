extends Area2D

@export var next_scene: PackedScene

func _on_body_entered(body: PhysicsBody2D):
	if body is not CharacterBody2D:
		return

	get_tree().change_scene_to_packed(next_scene)

func _ready() -> void:
	if not next_scene:
		printerr("Next scene not set in FinishArea")
	body_entered.connect(_on_body_entered)
