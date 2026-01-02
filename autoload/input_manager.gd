extends Node

var midi_input = preload("res://src/input/midi_input.gd").new()
var keyboard_input = preload("res://src/input/keyboard_input.gd").new()
var mic_input = preload("res://src/input/mic_input.gd").new()
signal note_event_sent(note: NoteEvent)
var current_input: int

func _ready():
	midi_input.midi_note_event_sent.connect(_on_note_event_sent)
	mic_input.mic_note_event_sent.connect(_on_note_event_sent)
	keyboard_input.keyboard_note_event_sent.connect(_on_note_event_sent)
	set_input(0)

func _on_note_event_sent(note: NoteEvent):
	note.action = ScaleManager.note_to_action(note) as Notes.Action
	emit_signal("note_event_sent", note)

func set_input(input: int):
	current_input = input
	var children = get_children()
	for child in children:
		remove_child(child)
	match input:
		0:
			add_child(midi_input)
		1:
			add_child(mic_input)
		2:
			add_child(keyboard_input)


func set_mic_threshold(threshold: float):
	mic_input.set_threshold(threshold)

func get_mic_threshold():
	return mic_input.threshold

func set_octave_from(from: int):
	mic_input.octaves_min = from

func set_octave_to(to: int):
	mic_input.octaves_max = to

func get_octave_from():
	return mic_input.octaves_min

func get_octave_to():
	return mic_input.octaves_max
