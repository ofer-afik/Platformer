extends Area2D

@onready var gameManager : Node = %GameManager

@onready var area2d : Area2D = $"."

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	area2d.body_entered.connect(_on_body_entered)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

# Called on coin area entered
func _on_body_entered(_body: Node2D) -> void:
	gameManager.add_coin()
	queue_free()
