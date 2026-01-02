extends Node2D

@onready var _audio_voice = $AudioStartVoice
@onready var _audio_sticks = $AudioStartDrumSticks
@onready var _audio_voice_line = $AudioVoiceLine

var _counter = 0.0
var _plays = 0

	
func _process(delta: float) -> void:
	if _plays >= 5:
		return
	_counter -= delta
	if _counter <= 0:
		_plays += 1
		_counter = TempoManager.get_tempo_time()
		if _plays > 4:
			_audio_voice_line.play()
			return
		_audio_voice.play()
		_audio_sticks.play()
