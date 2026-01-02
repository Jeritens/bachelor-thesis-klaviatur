extends Node

signal keyboard_note_event_sent(note)


# quick keyboard input for dev
func _input(input_event: InputEvent):
	var note = NoteEvent.new()
	note.octave = 4
	note.pressed = true
	note.velocity = 1
	if input_event.is_action_pressed("action_1"):
		note.action = 0
		note.note = ScaleManager.get_note(0)
		emit_signal("keyboard_note_event_sent", note)
	if input_event.is_action_pressed("action_2"):
		note.action = 1
		note.note = ScaleManager.get_note(1)
		emit_signal("keyboard_note_event_sent", note)
	if input_event.is_action_pressed("action_3"):
		note.action = 2
		note.note = ScaleManager.get_note(2)
		emit_signal("keyboard_note_event_sent", note)
	if input_event.is_action_pressed("action_4"):
		note.action = 3
		note.note = ScaleManager.get_note(3)
		emit_signal("keyboard_note_event_sent", note)
	if input_event.is_action_pressed("action_5"):
		note.action = 4
		note.note = ScaleManager.get_note(4)
		emit_signal("keyboard_note_event_sent", note)
	if input_event.is_action_pressed("action_6"):
		note.action = 5
		note.note = ScaleManager.get_note(5)
		emit_signal("keyboard_note_event_sent", note)
	if input_event.is_action_pressed("action_7"):
		note.action = 6
		note.note = ScaleManager.get_note(6)
		emit_signal("keyboard_note_event_sent", note)

func _unhandled_input(event: InputEvent):
	var note = NoteEvent.new()
	note.pressed = true
	note.velocity = 1
	if event is InputEventKey:
		if event.pressed:
			if event.keycode == KEY_Q:
				note.action = 0
				note.octave = 5
				note.note = ScaleManager.get_note(0)
				emit_signal("keyboard_note_event_sent", note)
			if event.keycode == KEY_1:
				note.action = 0
				note.octave = 6
				note.note = ScaleManager.get_note(0)
				emit_signal("keyboard_note_event_sent", note)
			if event.keycode == KEY_Z:
				note.action = 0
				note.octave = 3
				note.note = ScaleManager.get_note(0)
				emit_signal("keyboard_note_event_sent", note)

			if event.keycode == KEY_W:
				note.action = 1
				note.octave = 5
				note.note = ScaleManager.get_note(1)
				emit_signal("keyboard_note_event_sent", note)
			if event.keycode == KEY_2:
				note.action = 1
				note.octave = 6
				note.note = ScaleManager.get_note(1)
				emit_signal("keyboard_note_event_sent", note)
			if event.keycode == KEY_X:
				note.action = 1
				note.octave = 3
				note.note = ScaleManager.get_note(1)
				emit_signal("keyboard_note_event_sent", note)

			if event.keycode == KEY_E:
				note.action = 2
				note.octave = 5
				note.note = ScaleManager.get_note(2)
				emit_signal("keyboard_note_event_sent", note)
			if event.keycode == KEY_3:
				note.action = 2
				note.octave = 6
				note.note = ScaleManager.get_note(2)
				emit_signal("keyboard_note_event_sent", note)
			if event.keycode == KEY_C:
				note.action = 2
				note.octave = 3
				note.note = ScaleManager.get_note(2)
				emit_signal("keyboard_note_event_sent", note)

			if event.keycode == KEY_R:
				note.action = 3
				note.octave = 5
				note.note = ScaleManager.get_note(3)
				emit_signal("keyboard_note_event_sent", note)
			if event.keycode == KEY_4:
				note.action = 3
				note.octave = 6
				note.note = ScaleManager.get_note(3)
				emit_signal("keyboard_note_event_sent", note)
			if event.keycode == KEY_C:
				note.action = 3
				note.octave = 3
				note.note = ScaleManager.get_note(3)
				emit_signal("keyboard_note_event_sent", note)

			if event.keycode == KEY_U:
				note.action = 4
				note.octave = 5
				note.note = ScaleManager.get_note(4)
				emit_signal("keyboard_note_event_sent", note)
			if event.keycode == KEY_7:
				note.action = 4
				note.octave = 6
				note.note = ScaleManager.get_note(4)
				emit_signal("keyboard_note_event_sent", note)
			if event.keycode == KEY_M:
				note.action = 4
				note.octave = 3
				note.note = ScaleManager.get_note(4)
				emit_signal("keyboard_note_event_sent", note)

			if event.keycode == KEY_I:
				note.action = 5
				note.octave = 5
				note.note = ScaleManager.get_note(5)
				emit_signal("keyboard_note_event_sent", note)
			if event.keycode == KEY_8:
				note.action = 5
				note.octave = 6
				note.note = ScaleManager.get_note(5)
				emit_signal("keyboard_note_event_sent", note)
			if event.keycode == KEY_COMMA:
				note.action = 5
				note.octave = 3
				note.note = ScaleManager.get_note(5)
				emit_signal("keyboard_note_event_sent", note)

			if event.keycode == KEY_O:
				note.action = 6
				note.octave = 5
				note.note = ScaleManager.get_note(6)
				emit_signal("keyboard_note_event_sent", note)
			if event.keycode == KEY_9:
				note.action = 6
				note.octave = 6
				note.note = ScaleManager.get_note(6)
				emit_signal("keyboard_note_event_sent", note)
			if event.keycode == KEY_PERIOD:
				note.action = 6
				note.octave = 3
				note.note = ScaleManager.get_note(6)
				emit_signal("keyboard_note_event_sent", note)
