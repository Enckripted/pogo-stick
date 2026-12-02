extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

@export var MIN_BOUNCE_VEL: int
@export var BOUNCE_LOSS: float

@export var TURN_SPEED_RAD: float

var charge = 0

func turn(dir: float):
	rotation += TURN_SPEED_RAD*dir

func handle_charge(charge_held: bool):
	pass

func bounce():
	#neg is up
	var bounce_dir = Vector2.UP.rotated(rotation)
	var bounce_mag = max(MIN_BOUNCE_VEL, velocity.length() * BOUNCE_LOSS)
	print(bounce_dir, bounce_mag)
	velocity = bounce_dir * bounce_mag

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		bounce()

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	turn(direction)
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
