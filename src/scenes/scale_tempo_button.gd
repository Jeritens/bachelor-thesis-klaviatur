extends OptionButton


func _ready():
	get_popup().id_pressed.connect(_on_id_pressed)
	for tempo in TempoManager.TEMPOS:
		add_item(str(tempo))
	selected = TempoManager.get_tempo_index()


func _on_id_pressed(id: int):
	var tempo = TempoManager.TEMPOS[id]
	TempoManager.set_tempo(tempo)
