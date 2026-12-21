extends AnimatedSprite2D

@onready var footstep_sfx : AudioStreamPlayer2D = $"../AudioStreamPlayer2D"

var footstep_timer : float = 0.0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if animation != "running":
		footstep_timer = 0.0
		return

	footstep_timer += delta
	if footstep_timer >= 0.1:
		footstep_timer -= 0.1
		footstep_sfx.play()
