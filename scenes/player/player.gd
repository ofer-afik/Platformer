extends CharacterBody2D

@onready var animatedSprite : AnimatedSprite2D = $"AnimatedSprite2D"
@onready var jump_buffer_timer : Timer = $"JumpBuffer"
@onready var coyote_time_timer : Timer = $"CoyoteTime"
@onready var max_jump_timer : Timer = $"MaxVarJumpHeight"

@export var acceleration : float = 1500.0
@export var gravity : float = 750.0
@export var terminal_velocity : float = 1000.0
@export var speed : float = 175.0
@export var jump_velocity : float = -225.0
@export var jump_cutoff : float = 0.6

var wasOnFloorLastFrame : bool = false

func _physics_process(delta: float) -> void:
	# Gravity
	if not is_on_floor():
		velocity.y = move_toward(velocity.y, terminal_velocity, gravity * delta)

	# X-Axis movement
	var direction : int = int(Input.get_axis("move_left", "move_right"))

	velocity.x = move_toward(velocity.x, speed * direction, acceleration * delta)

	# Jump
	if not is_on_floor() and wasOnFloorLastFrame:
		coyote_time_timer.start()

	if Input.is_action_just_pressed("jump"):
		if not coyote_time_timer.is_stopped() or is_on_floor():
			velocity.y = jump_velocity
			coyote_time_timer.stop()
		else:
			jump_buffer_timer.start()

	if not jump_buffer_timer.is_stopped() and is_on_floor():
			velocity.y = jump_velocity
			jump_buffer_timer.stop()
	if velocity.y < 0 and Input.is_action_just_released("jump"):
		velocity.y *= jump_cutoff

	# Animation
	if direction > 0:
		animatedSprite.flip_h = false
	elif direction < 0:
		animatedSprite.flip_h = true

	if not is_on_floor():
		animatedSprite.play("jump")
	elif direction == 0:
		animatedSprite.play("idle")
	else:
		animatedSprite.play("running")

	wasOnFloorLastFrame = is_on_floor()

	move_and_slide()
