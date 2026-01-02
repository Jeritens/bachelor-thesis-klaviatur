extends CharacterBody2D

var _health := 3
var _tempo := 100
var _half_beat

@onready var body_animated = $BodyAnimated
@onready var _head_animated = $HeadAnimated
@onready var animation_player = $AnimationPlayer
@onready var spell_manager: SpellManager = $SpellManager
@onready var timer := Timer.new()
@onready var timer_damage := Timer.new()
@onready var _audio_damage = $AudioDamage

signal health_changed(health: int)

func _ready():
	InputManager.note_event_sent.connect(_on_note_event_sent)
	_tempo = TempoManager.get_tempo()
	_half_beat = 60.0/_tempo/2
	animation_player.speed_scale = TempoManager.get_tempo_scale()

	timer.wait_time = (TempoManager.get_tempo_time() * 0.25)
	timer.one_shot = true
	timer.timeout.connect(func(): body_animated.animation = "idle")
	add_child(timer)

	timer_damage.wait_time = (TempoManager.get_tempo_time())
	timer_damage.one_shot = true
	timer_damage.timeout.connect(func(): _head_animated.animation = "default")
	add_child(timer_damage)

func _on_note_event_sent(note_event: NoteEvent):
	if not note_event.pressed:
		return 
	if note_event.action == -1:
		return false
	
	body_animated.animation = "play"
	spell_manager.add_spell_by_note_event(note_event)
	timer.start()


func take_damage(_amount: float):
	_health -= 1 
	health_changed.emit(_health)
	_head_animated.animation = "damage"
	timer_damage.start()
	_audio_damage.play()

	if(_health <= 0):
		#play animation and sound
		var game_over_timer = Timer.new()
		game_over_timer.wait_time = TempoManager.get_tempo_time()
		game_over_timer.one_shot = true
		game_over_timer.timeout.connect(func():GameManager.game_over())
		add_child(game_over_timer)
		game_over_timer.start()
	
