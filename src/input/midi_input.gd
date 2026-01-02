extends Node

signal midi_note_event_sent(note)

func _ready():
	OS.open_midi_inputs()


func _input(input_event):
	if input_event is InputEventMIDI:
		print(Time.get_ticks_msec())
		var note = NoteEvent.new()
		note.note = input_event.pitch%12
		note.octave = input_event.pitch/12 -1
		note.pressed = (input_event.message == MIDI_MESSAGE_NOTE_ON and input_event.velocity > 0)
		note.velocity = input_event.velocity/127.0
		emit_signal("midi_note_event_sent", note)

