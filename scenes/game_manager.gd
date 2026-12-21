extends Node

@onready var scoreLabelPath : NodePath = "/root/Game/World/Text/ScoreLabel"
@onready var worldPath : NodePath = $"../World".get_path()

var worldReset : PackedScene = PackedScene.new()

var score : int = 0

func _ready() -> void:
	_set_owner_recursive(get_node(worldPath))
	worldReset.pack(get_node(worldPath))

func add_coin():
	$"../GlobalAudio/CoinSFX".play()
	score += 1
	get_node(scoreLabelPath).text = "Great Job!\nYou reached the end!\n\nYou got %d coins." % score

func restart() -> void:
	score = 0

	var world : Node2D = get_node(worldPath)
	world.name = "WorldOld"
	world.queue_free()
	add_sibling(worldReset.instantiate())


func _set_owner_recursive(parent: Node) -> void:
	for child in parent.get_children():
		child.owner = get_node(worldPath)
		_set_owner_recursive(child)
