extends CharacterBody2D


@export var SPEED = 300.0
@export var JUMP_VELOCITY = 400.0
@export var gravity: int = 100
@onready var ray_left: RayCast2D = $raycasts/ray_left
@onready var ray_right: RayCast2D = $raycasts/ray_right



func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity.y += gravity * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		JUMP_VELOCITY = -400.0
		velocity.y = JUMP_VELOCITY
		
	if Input.is_action_just_pressed("jump") and ray_left.is_colliding():
		JUMP_VELOCITY = 400.0
		velocity.y = JUMP_VELOCITY
		
	if Input.is_action_just_pressed("jump") and ray_right.is_colliding():
		JUMP_VELOCITY = 400.0
		velocity.y = JUMP_VELOCITY
		
	if Input.is_action_pressed("left"):
		velocity.x = -SPEED
		$CollisionShape2D/Sprite2D.flip_h = true
	elif  Input.is_action_pressed("right"):
		velocity.x = SPEED
		$CollisionShape2D/Sprite2D.flip_h = false
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
