extends Node

var _score := 0
var _current_high_score := 0
var _wave := 0
var _is_new_high_score = false
@onready var level = preload("res://src/scenes/level.tscn")
@onready var main_menu = preload("res://src/scenes/main_menu.tscn")
@onready var score_screen = preload("res://src/scenes/score_screen.tscn")
var _high_scores: HighScore


signal score_changed(score)
signal wave_changed(wave)

const FILE_PATH = "user://highscore_saves.save"

func _ready() -> void:
	_high_scores = HighScore.new()
	_load_highscore()
	ScaleManager.scale_changed.connect(_on_scale_changed)
	TempoManager.tempo_changed.connect(_on_tempo_changed)
	

func add_score(points: int):
	_score += points
	emit_signal("score_changed", _score)

func get_score():
	return _score

func get_high_score():
	return _current_high_score

func get_high_score_text():
	if _is_new_high_score:
		return "new highscore!"
	else:
		return "current highscore: " + str(_current_high_score)

func game_over():
	if _score > _current_high_score:
		_current_high_score = _score
		_is_new_high_score = true
		_save_highscore()
	get_tree().change_scene_to_packed.call_deferred(main_menu)

func set_wave(wave: int):
	_wave = wave
	emit_signal("wave_changed", _wave)

func get_wave():
	return _wave

func start_game():
	_is_new_high_score = false
	_score = 0
	get_tree().change_scene_to_packed(level)

func _save_highscore():
	_high_scores.set_highscore(_current_high_score, TempoManager.get_tempo(), ScaleManager.current_scale_type, ScaleManager.current_scale_note)
	var save_data = _high_scores.save()
	var save_file = FileAccess.open(FILE_PATH, FileAccess.WRITE)
	save_file.store_var(save_data)

func _load_highscore():
	if not FileAccess.file_exists(FILE_PATH):
		_save_highscore()
		return
	var save_file = FileAccess.open(FILE_PATH, FileAccess.READ)

	var save_data = save_file.get_var()

	_high_scores.load(save_data)

	_reload_score()

func _reload_score():
	_is_new_high_score = false
	_current_high_score = _high_scores.get_highscore(TempoManager._current_tempo, ScaleManager.current_scale_type, ScaleManager.current_scale_note)
	_score = 0
	score_changed.emit(0)

func _on_tempo_changed(_tempo):
	_reload_score()

func _on_scale_changed(_scale):
	_reload_score()

func exit():
	get_tree().quit()

func get_highschores()-> HighScore:
	return _high_scores


func go_main():
	get_tree().change_scene_to_packed.call_deferred(main_menu)

func go_stats():
	get_tree().change_scene_to_packed.call_deferred(score_screen)
