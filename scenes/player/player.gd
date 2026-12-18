extends CharacterBody2D

@onready var animatedSprite = $"AnimatedSprite2D"

@export var SPEED : float = 150.0
@export var JUMP_VELOCITY : float = -250.0

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction : int = int(Input.get_axis("move_left", "move_right"))
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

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

	move_and_slide()
