extends CharacterBody2D

# Movement constants
const SPEED = 200
const JUMP_VELOCITY = -400
const GRAVITY = 1000
@onready var sprite_2d: AnimatedSprite2D = $Sprite2D

func _physics_process(delta):
	var direction = 0

	# Left/right movement
	if Input.is_action_pressed("move_left"):
		direction -= 1
	if Input.is_action_pressed("move_right"):
		direction += 1

	velocity.x = direction * SPEED  

	# Apply gravity
	if not is_on_floor():
		velocity.y += GRAVITY * delta
	else:
		if Input.is_action_just_pressed("jump"):
			velocity.y = JUMP_VELOCITY

	move_and_slide()
	
	
