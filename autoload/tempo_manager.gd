extends Node

const DEFAULT_TEMPO := 100
const TEMPOS =[50, 100, 150, 200]
var _current_tempo := 100
var _tempo_scale : float

signal tempo_changed(new_tempo)

func  _ready():
	set_tempo(DEFAULT_TEMPO)

func get_tempo():
	return _current_tempo 

func get_tempo_time():
	return 60.0 / _current_tempo

func get_tempo_scale():
	return _tempo_scale

func set_tempo(tempo: int):
	_current_tempo = tempo
	_calc_tempo_scale()
	tempo_changed.emit(_current_tempo)

func get_tempo_index():
	return TEMPOS.find(_current_tempo)

func _calc_tempo_scale():
	_tempo_scale = float(_current_tempo)/DEFAULT_TEMPO
	

