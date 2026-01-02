extends MarginContainer

@onready var _score = $VBoxContainer/HBoxContainer/Score
@onready var _wave = $VBoxContainer/HBoxContainer/Wave

func _ready():
	GameManager.score_changed.connect(_on_score_changed)
	GameManager.wave_changed.connect(_on_wave_changed)
	_score.text ="Score: " +  str(GameManager.get_score())
	_wave.text = "Wave: " + str(GameManager.get_wave())


func _on_score_changed(score: int):
	_score.text = "Score: " + str(score)

func _on_wave_changed(wave: int):
	_wave.text = "Wave: " + str(wave)

func _on_button_pressed() -> void:
	GameManager.game_over()
