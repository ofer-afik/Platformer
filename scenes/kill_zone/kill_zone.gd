extends Area2D

@onready var area2d : Area2D = $"."
@onready var timer : Timer = $"Timer"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	area2d.body_entered.connect(_on_body_entered)
	timer.timeout.connect(_on_timer_timeout)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

# Called on killzone area entered
func _on_body_entered(_body: Node2D) -> void:
	_body.get_node("CollisionShape2D").queue_free()
	timer.start()

# Called on timer finish
func _on_timer_timeout() -> void:
	get_tree().reload_current_scene()
