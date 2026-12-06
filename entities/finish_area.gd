extends Area2D

@export var next_scene: PackedScene

@onready var stopwatch := get_tree().current_scene.get_node("Stopwatch") as Stopwatch

var won := false

func win(player: Player):
	player.win.emit()
	won = true

	var level_id = get_tree().current_scene.get_meta("level_id") as int
	BestTimes.post_time(level_id, stopwatch.elapsed)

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
	win(player)
	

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
