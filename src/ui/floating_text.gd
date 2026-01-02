extends Label


func show_text(value, color: Color = Color.WHITE):
	text = value
	var tween = get_tree().create_tween()
	var tween2 = get_tree().create_tween()
	tween.tween_property(self, "modulate:a", 0.0,  TempoManager.get_tempo_time()).set_trans(Tween.TRANS_LINEAR)
	tween2.tween_property(self, "position", Vector2(randi_range(20, -20), -20),  TempoManager.get_tempo_time()).set_trans(Tween.TRANS_LINEAR)
	tween.tween_callback(queue_free)
	tween2.tween_callback(queue_free)
	
func show_text_global_position(value , glob_position: Vector2,color: Color = Color.WHITE):
	global_position = glob_position
	modulate = color
	text = value
	var tween = get_tree().create_tween()
	tween.tween_property(self, "modulate:a", 0.0,  TempoManager.get_tempo_time()*2).set_trans(Tween.TRANS_LINEAR)
	tween.tween_callback(queue_free)
	var tween2 = get_tree().create_tween()
	tween2.tween_property(self, "scale", Vector2(4,4),  TempoManager.get_tempo_time()).set_trans(Tween.TRANS_LINEAR)
	tween2.tween_callback(queue_free)
	
	
	
