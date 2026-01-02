extends Node

var current_scale_type: Notes.Scale
var current_scale_note: Notes.Note
var scale = []
signal scale_changed(scale)

func  _ready():
	current_scale_type = Notes.Scale.MAJOR
	current_scale_note = Notes.Note.C
	_set_scale()


func get_scale_note():
	return current_scale_note


func get_scale_type():
	return current_scale_type


func set_scale_note(note: Notes.Note):
	current_scale_note = note
	_set_scale()


func set_scale_type(type: Notes.Scale):
	current_scale_type = type
	_set_scale()

func get_note(index: int):
	if(index > scale.size()):
		return scale[0]
	return scale[index]

func _set_scale():
	const major = [0,2,4,5,7,9,11]
	const minor = [0,2,3,5,7,8,10]
	if(current_scale_type == Notes.Scale.MAJOR):
		scale = major.map(func(note): return Notes.note_by_index((note+current_scale_note)%12))
	if(current_scale_type == Notes.Scale.MINOR):
		scale = minor.map(func(note): return Notes.note_by_index((note+current_scale_note)%12))
	emit_signal("scale_changed",scale)


func note_to_action(noteEvent: NoteEvent):
	var note = noteEvent.note
	var action = scale.find(note)
	return action

