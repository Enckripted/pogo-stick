extends Area2D

@export var next_scene: PackedScene

var won := false

func next_level():
	get_tree().change_scene_to_packed(next_scene)

func reset_level():
	get_tree().reload_current_scene()

func _on_body_entered(body: PhysicsBody2D):
	if body is not Player:
		return

	var player = body as Player
	if player.dead:
		return
	player.win.emit()
	won = true

func _ready() -> void:
	if not next_scene:
		printerr("Next scene not set in FinishArea")
	body_entered.connect(_on_body_entered)

func _process(_delta: float) -> void:
	if not won:
		return

	if Input.is_action_just_pressed("ui_accept"):
		next_level()
	if Input.is_action_just_pressed("retry_level"):
		reset_level()
