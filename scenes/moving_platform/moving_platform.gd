extends Node2D

@onready var animationplayer : AnimationPlayer = $"AnimatableBody2D/AnimationPlayer"

@export var start_time : float = 0.0
@export var speed : float = 1.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animationplayer.speed_scale = speed
	animationplayer.play("move")
	animationplayer.seek(start_time, true)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
