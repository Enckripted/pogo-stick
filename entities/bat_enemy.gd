extends PathFollow2D

@export var speed: float

@onready var level := get_tree().current_scene as Level
@onready var bat_area := $BatArea as Area2D

var forward = true

func _on_body_entered(body: PhysicsBody2D):
	if body is not Player:
		return
	
	var player = body as Player
	player.hit.emit()

func _ready() -> void:
	bat_area.body_entered.connect(_on_body_entered)

func _process(delta: float) -> void:
	progress += speed * delta * (1 if forward else -1)
	if progress_ratio == 1:
		forward = false
	elif progress_ratio == 0:
		forward = true 
