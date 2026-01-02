extends Node2D
class_name Wave

const WAVE_SCENE: PackedScene = preload("res://src/player/wave.tscn")

var _base_damage = 20.0
var _damage_per_target = 2.0
var _target_counter = 0
var _speed = 400* TempoManager._tempo_scale
var _lifetime = TempoManager.get_tempo_time()*4
var _counter = 0.0
var direction: Vector2
var starting_position: Vector2

@onready var _spell = $Spell
@onready var _icon = $Icon
var _stopped = false
var _ready_to_delete = false
var damage: Damage
@onready var _audio = $AudioStreamPlayer2D

static func new_wave(starting_pos: Vector2, dir: Vector2, damage_setup: Damage) -> Wave:
	var wave = WAVE_SCENE.instantiate()
	wave.direction = dir
	wave.starting_position = starting_pos
	wave.damage = damage_setup
	return wave

func _ready():
	_icon.visible = false
	global_position = starting_position
	look_at(direction + global_position)


func _process(delta: float) -> void:
	if _stopped:
		if _ready_to_delete:
			queue_free()
		return
	_counter += delta
	if(_counter >= _lifetime):
		_stop()
	elif not direction:
		direction = Vector2.from_angle(randf()*360)
	global_position = global_position + (direction.normalized() * delta * _speed)

func _on_spell_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		if body.has_method("take_damage"):
			damage.damage = (_base_damage + _damage_per_target * _target_counter) * damage.bonus
			body.take_damage(damage)
			_target_counter += 1

func _stop():
	_icon.visible = true
	_spell.queue_free()
	_stopped = true
	_audio.stop()

func queue_delete():
	_ready_to_delete = true
