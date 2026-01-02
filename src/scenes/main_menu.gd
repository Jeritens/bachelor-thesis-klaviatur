extends Control

@onready var mic_threshold: Label =  $TabContainer/MarginContainer/VBoxContainer/CenterContainer4/VBoxContainer/MicThreshold
@onready var mic_slider = $TabContainer/MarginContainer/VBoxContainer/CenterContainer4/VBoxContainer/HSlider
@onready var input_option = $TabContainer/MarginContainer/VBoxContainer/CenterContainer4/VBoxContainer/InputOptionButton
@onready var input_check: Label = $"TabContainer/MarginContainer/VBoxContainer/CenterContainer4/VBoxContainer/Input Check" 
@onready var score_label: Label = $TabContainer/MarginContainer/VBoxContainer/CenterContainer/VBoxContainer/Score
@onready var high_score_label: Label = $TabContainer/MarginContainer/VBoxContainer/CenterContainer/VBoxContainer/Highscore
@onready var score_screen = $TabContainer/ScoreScreen
@onready var tab_container = $TabContainer
@onready var mic_min_octave = $TabContainer/MarginContainer/VBoxContainer/CenterContainer4/VBoxContainer/VBoxContainer2/HBoxContainer/OctaveFrom
@onready var mic_max_octave = $TabContainer/MarginContainer/VBoxContainer/CenterContainer4/VBoxContainer/VBoxContainer2/HBoxContainer2/OctaveTo

func _ready() -> void:
	InputManager.note_event_sent.connect(_on_note_event_sent)
	mic_threshold.text = "Mic Threshold: " + str(InputManager.get_mic_threshold())
	mic_slider.value = InputManager.get_mic_threshold()
	score_label.text = "Score: " + str(GameManager.get_score())
	high_score_label.text = GameManager.get_high_score_text()
	GameManager.score_changed.connect(_on_score_changed)
	score_screen.back_button_pressed.connect(_on_back_pressed)
	input_option.selected = InputManager.current_input
	mic_min_octave.selected = InputManager.get_octave_from() - 1
	mic_max_octave.selected = 5 - InputManager.get_octave_to()

func _on_button_pressed() -> void:
	GameManager.start_game()

func _on_h_slider_value_changed(value: float) -> void:
	InputManager.set_mic_threshold(value)
	mic_threshold.text = "Mic Threshold: " + str(value)


func _on_option_button_item_selected(index: int) -> void:
	InputManager.set_input(index)


func _on_octave_from_item_selected(index: int) -> void:
	InputManager.set_octave_from(index+1)


func _on_octave_to_item_selected(index: int) -> void:
	InputManager.set_octave_to(index+5)

func _on_note_event_sent(note: NoteEvent):
	input_check.text = "Input Check: " + Notes.note_to_string(note.note) + str(note.octave)

func _on_score_changed(_score: int):
	score_label.text = "Score: " + str(GameManager.get_score())
	high_score_label.text = GameManager.get_high_score_text()


func _on_quit_pressed() -> void:
	GameManager.exit()


func _on_stats_pressed() -> void:
	tab_container.current_tab = 1

func _on_back_pressed():
	tab_container.current_tab = 0
