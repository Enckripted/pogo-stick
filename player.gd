class_name Player
extends CharacterBody2D

signal die

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

@export var MIN_BOUNCE_VEL: float
@export var BOUNCE_LOSS: float

@export var CHARGE_IMPULSE: float
@export var CHARGE_TIME: float

@export var TURN_SPEED_RAD: float

@export var MAX_ANGLE: float

@onready var spawn_point := get_tree().current_scene.get_node("Spawn") as Node2D

var charge := 0.0

"""
func handle_charge(charge_held: bool, delta: float):
	if charge_held:
		charge = max(0, charge-delta)
		return
	charge = min(CHARGE_TIME, charge+delta)
"""

func collision_should_kill(collision: KinematicCollision2D) -> bool:
	if collision.get_collider() is TileMapLayer:
		var tile_map = collision.get_collider() as TileMapLayer
		var coord = tile_map.get_coords_for_body_rid(collision.get_collider_rid())
		var tile = tile_map.get_cell_tile_data(coord)
		if tile.get_custom_data("kills"):
			return true
	
	print("angle ",rad_to_deg(collision.get_angle(up_direction)), " bad is ", floor_max_angle)
	var angle = collision.get_angle(up_direction)
	return angle > deg_to_rad(floor_max_angle)

func start_at_spawn():
	if not spawn_point:
		printerr("No spawn point set.")
		return
	position = spawn_point.position
	velocity = Vector2.ZERO
	rotation = 0


func kill_player():
	start_at_spawn()
	
func bounce():
	#neg is up
	var bounce_dir = Vector2.UP.rotated(rotation)
	var bounce_mag = max(MIN_BOUNCE_VEL, velocity.length() * BOUNCE_LOSS)
	#var charge_mag = CHARGE_IMPULSE + charge/CHARGE_TIME

	#print(bounce_dir, bounce_mag)#, " ", charge_mag)
	velocity = bounce_dir * (bounce_mag)#+charge_mag)
	
func _ready() -> void:
	start_at_spawn()
	floor_max_angle = MAX_ANGLE
	die.connect(kill_player)

func _physics_process(delta: float) -> void:
	var direction := Input.get_axis("ui_left", "ui_right")
	rotation += TURN_SPEED_RAD * direction * delta

	#handle_charge(Input.is_action_pressed("ui_up"), delta)
	
	up_direction = Vector2.UP.rotated(rotation)
	var collision := move_and_collide(velocity * delta)

	if collision and collision_should_kill(collision):
		kill_player()
	elif collision:
		bounce()
	else:
		velocity += get_gravity() * delta
		
