class_name Player
extends CharacterBody2D

signal die
signal win

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

@export var MIN_BOUNCE_VEL: float
@export var BOUNCE_LOSS: float

@export var CHARGE_IMPULSE: float
@export var CHARGE_TIME: float

@export var TURN_SPEED_RAD: float
@export var DEATH_SPEED_RAD_RANGE: float

@export var MAX_ANGLE: float

@export var GOD_MODE: bool

@export var ragdoll_scene: PackedScene

@onready var sprite := $Sprite2D as Sprite2D
@onready var audio_player := $BounceSoundStream as AudioStreamPlayer2D
@onready var pogo_area := $Pogo as Area2D
@onready var spawn_point := get_tree().current_scene.get_node("Spawn") as Node2D

var dead := false
var won := false
var current_ragdoll: RigidBody2D

func _pogo_on_body_enter(_body: Node2D):
	if dead or won:
		return
	bounce()

func _on_win():
	velocity = Vector2.ZERO
	rotation = 0
	won = true
	print(won)

func start_at_spawn():
	if not spawn_point:
		printerr("No spawn point set.")
		return
	position = spawn_point.position
	velocity = Vector2.ZERO
	rotation = 0

func spawn_ragdoll():
	current_ragdoll = ragdoll_scene.instantiate()
	current_ragdoll.position = position
	current_ragdoll.rotation = rotation
	current_ragdoll.linear_velocity = velocity
	current_ragdoll.angular_velocity = randf_range(-1, 1) * DEATH_SPEED_RAD_RANGE
	get_tree().current_scene.add_child(current_ragdoll)

func despawn_ragdoll():
	current_ragdoll.queue_free()
	current_ragdoll = null

func try_kill_player():
	if GOD_MODE or won or dead:
		return
	dead = true
	sprite.visible = false
	spawn_ragdoll()

func respawn_player():
	get_tree().reload_current_scene()
	"""dead = false
	sprite.visible = true
	start_at_spawn()
	if current_ragdoll:
		despawn_ragdoll()"""

func collision_should_kill(collision: KinematicCollision2D) -> bool:
	if collision.get_collider() != self:
		return true

	var angle = collision.get_angle(up_direction)
	return angle > deg_to_rad(floor_max_angle)
	"""
	if collision.get_collider() is TileMapLayer:
		var tile_map = collision.get_collider() as TileMapLayer
		var coord = tile_map.get_coords_for_body_rid(collision.get_collider_rid())
		var tile = tile_map.get_cell_tile_data(coord)
		if tile.get_custom_data("kills"):
			return true
	
	#print("angle ",rad_to_deg(collision.get_angle(up_direction)), " bad is ", floor_max_angle)
	#
	return false"""
	
func bounce():
	#neg is up
	var bounce_dir = Vector2.UP.rotated(rotation)
	var bounce_mag = max(MIN_BOUNCE_VEL, velocity.length() * BOUNCE_LOSS)
	velocity = bounce_dir * (bounce_mag)

	audio_player.play(0)
	
func _ready() -> void:
	start_at_spawn()
	floor_max_angle = MAX_ANGLE
	die.connect(try_kill_player)
	win.connect(_on_win)
	pogo_area.body_entered.connect(_pogo_on_body_enter)

func _process(_delta: float) -> void:
	#TODO: create UI to show that the player is dead and press space to respawn
	var accepted = Input.is_action_just_pressed("ui_accept") 
	if dead and accepted:
		respawn_player()

func _physics_process(delta: float) -> void:
	if dead: # if they are dead (and invisible) we dont want the camera to move
		return
	
	if not won:
		var direction := Input.get_axis("ui_left", "ui_right")
		rotation += TURN_SPEED_RAD * direction * delta

	up_direction = Vector2.UP.rotated(rotation)
	var collision := move_and_collide(velocity * delta)

	#won is set on win screen, so don't kill them then
	if collision and collision_should_kill(collision):
		try_kill_player()
	else:
		velocity += get_gravity() * delta
