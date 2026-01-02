extends OptionButton

func _ready():
	get_popup().id_pressed.connect(_on_id_pressed)
	for note in  Notes.Note:
		add_item(note)
	selected = ScaleManager.current_scale_note


func _on_id_pressed(id: int):
	ScaleManager.set_scale_note(id)

