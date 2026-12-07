extends Area2D

@export var next_scene: PackedScene

@onready var level := get_tree().current_scene as Level

func _on_body_entered(body: PhysicsBody2D):
	if body is not Player:
		return

	if level.player_died:
		return
	level.player_win.emit()

func _ready() -> void:
	if not next_scene:
		printerr("Next scene not set in FinishArea")
	body_entered.connect(_on_body_entered)