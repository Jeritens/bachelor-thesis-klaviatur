extends OptionButton


func _ready():
	get_popup().id_pressed.connect(_on_id_pressed)
	for scale_type in  Notes.Scale:
		add_item(scale_type)
	selected = ScaleManager.get_scale_type()


func _on_id_pressed(id: int):
	ScaleManager.set_scale_type(id)
