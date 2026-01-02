extends Node2D
class_name Slow

const SLOW_SCENE: PackedScene = preload("res://src/player/slow.tscn")

@export var _lifetime = .2
@export var  _slow_speed_multiplier = .5
var _counter = 0.0
var _has_casted = false
var _is_ready = false
var starting_position

@onready var _spell = $Spell
@onready var _icon = $Icon
var _stopped = false
var _ready_to_delete = false
var damage: Damage


static func new_slow(starting_pos: Vector2, damage_setup: Damage) -> Slow:
	var slow= SLOW_SCENE.instantiate()
	slow.starting_position = starting_pos
	slow.damage = damage_setup
	return slow

func _ready():
	damage.slow_speed_mult = _slow_speed_multiplier
	damage.slow_duration = TempoManager.get_tempo_time() * damage.bonus
	global_position = starting_position
	_icon.visible = false


func _process(delta: float) -> void:
	if _stopped:
		if _ready_to_delete:
			queue_free()
		return 
	_counter += delta
	if _counter > _lifetime:
		_stop()


func _physics_process(_delta: float) -> void:
	if _is_ready and not _has_casted:
		cast()
	else:
		_is_ready = true

func cast():
	_has_casted = true
	var bodies = _spell.get_overlapping_bodies()
	for body in bodies:
		if body.is_in_group("enemy"):
			if body.has_method("take_damage"):
				body.take_damage(damage)
	

func _stop():
	_spell.queue_free()
	_stopped = true
	_icon.visible = true

func queue_delete():
	_ready_to_delete = true
