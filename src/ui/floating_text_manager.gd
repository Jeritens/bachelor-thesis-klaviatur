extends Node2D
var floating_text_preload = preload("res://src/ui/floating_text.tscn")


func show_value(text, color: Color = Color.WHITE):
	var floating_text = floating_text_preload.instantiate()
	add_child(floating_text)
	floating_text.show_text(text)

func show_value_at(text, pos: Vector2, color: Color = Color.WHITE):
	var floating_text = floating_text_preload.instantiate()
	add_child(floating_text)
	floating_text.show_text_global_position(text, pos, color)
