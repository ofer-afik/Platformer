extends Node2D

@onready var sprite : AnimatedSprite2D = $"AnimatedSprite2D"
@onready var rayLeft : RayCast2D = $"RayCastLeft"
@onready var rayRight : RayCast2D = $"RayCastRight"

@export var velocity : Vector2 = Vector2(1.0, 0.0)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	position += velocity * _delta

	if velocity.x > 0 and rayRight.is_colliding():
		velocity.x *= -1
		sprite.flip_h = not sprite.flip_h

	elif velocity.x < 0 and rayLeft.is_colliding():
		velocity.x *= -1
		sprite.flip_h = not sprite.flip_h
