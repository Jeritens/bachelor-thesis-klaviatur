extends AnimatedSprite2D

@onready var _player = get_tree().get_first_node_in_group("player")

func _process(_delta: float) -> void:
	var is_h_flip = (_player.global_position.x - global_position.x) > 0 
	flip_h = is_h_flip 
	
