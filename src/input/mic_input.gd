extends Node

var recording: AudioStreamWAV
var spectrum: AudioEffectSpectrumAnalyzerInstance
var capture: AudioEffectCapture

const A4_FREQUENCY := 440.0
const OCTAVE := 4
const SEMITONE_RANGE := 0.5
var ranges = {}
var audioStreamPlayer 
var last_note

var octaves_min := 1
var octaves_max := 8
var threshold := -40.0


signal mic_note_event_sent(note_event: NoteEvent)

func _enter_tree() -> void:
	audioStreamPlayer =  AudioStreamPlayer.new()
	audioStreamPlayer.bus = "Record"
	audioStreamPlayer.stream = AudioStreamMicrophone.new()
	audioStreamPlayer.autoplay = true
	audioStreamPlayer.stream_paused = false
	add_child(audioStreamPlayer)
	var idx = AudioServer.get_bus_index("Record")
	spectrum = AudioServer.get_bus_effect_instance(idx, 1)
	capture = AudioServer.get_bus_effect(idx, 2)


func _exit_tree() -> void:
	remove_child(audioStreamPlayer)
	audioStreamPlayer.queue_free()
	

func _ready():
	for octave in range(1,8):
		for note in 12:
			ranges.set(Notes.note_to_string(note)+str(octave),[_get_frequency(note,octave,-SEMITONE_RANGE),_get_frequency(note,octave,SEMITONE_RANGE), octave, note ])

func _get_frequency(note: Notes.Note, octave: int, offset: float = 0):
	var octave_offset = (octave - OCTAVE) *12
	var note_offset = (note - Notes.Note.A)
	var semitones = octave_offset + note_offset
	var frequency = A4_FREQUENCY * pow(2,((semitones+offset)/12.0))
	return frequency

func set_threshold(new_threshold: float):
	threshold = new_threshold

func _process(_delta: float) -> void:
	if spectrum == null:
		return

	var data = null
	var max_db := threshold

	for note in ranges:
		if octaves_min <= ranges[note][2] and ranges[note][2] <= octaves_max:
			var lower = ranges[note][0]
			var upper = ranges[note][1]
			var magnitude = spectrum.get_magnitude_for_frequency_range(lower,upper).length()
			var db = linear_to_db(magnitude)
			if db > max_db:
				max_db = db
				data = note

	if data != last_note:
		last_note = data
		if last_note:
			var note_event = NoteEvent.new()
			note_event.pressed = true
			note_event.note = ranges[data][3]
			note_event.octave = ranges[data][2]
			mic_note_event_sent.emit(note_event)
