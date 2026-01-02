extends Control

@onready var major_scores = $MarginContainer/VBoxContainer/HSplitContainer/VBoxContainer/HSplitContainer/MajorStats
@onready var major_notes = $MarginContainer/VBoxContainer/HSplitContainer/VBoxContainer/HSplitContainer/MajorNotes
@onready var minor_scores = $MarginContainer/VBoxContainer/HSplitContainer/VBoxContainer2/HSplitContainer/MinorStats
@onready var minor_notes = $MarginContainer/VBoxContainer/HSplitContainer/VBoxContainer2/HSplitContainer/MinorNotes

@onready var tab_bar:TabBar = $MarginContainer/VBoxContainer/TabBar

signal back_button_pressed()


func _ready() -> void:
	for tempo in TempoManager.TEMPOS:
		tab_bar.add_tab("Tempo: " + str(tempo))
	tab_bar.current_tab = 1
	_show_score_for_tempo(TempoManager.TEMPOS[1])

func _on_button_pressed() -> void:
	back_button_pressed.emit()

func _on_tab_bar_tab_clicked(tab: int) -> void:
	_show_score_for_tempo(TempoManager.TEMPOS[tab])


func _show_score_for_tempo(tempo: int):
	for child in major_scores.get_children():
		child.queue_free()
	for child in major_notes.get_children():
		child.queue_free()
	for child in minor_scores.get_children():
		child.queue_free()
	for child in minor_notes.get_children():
		child.queue_free()

	var high_scors: HighScore = GameManager.get_highschores()
	for note in Notes.Note.values():
		var score =  high_scors.get_highscore(tempo, Notes.Scale.MAJOR, note)
		var label_note = Label.new()
		label_note.text = Notes.note_to_string(note)+":"
		var label_score = Label.new()
		label_score.text = str(score)
		major_scores.add_child(label_score)
		major_notes.add_child(label_note)

	for note in Notes.Note.values():
		var score =  high_scors.get_highscore(tempo, Notes.Scale.MINOR, note)
		var label_note = Label.new()
		label_note.text = Notes.note_to_string(note)+":"
		var label_score = Label.new()
		label_score.text = str(score)
		minor_scores.add_child(label_score)
		minor_notes.add_child(label_note)

	
