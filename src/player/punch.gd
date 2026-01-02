extends Node2D
class_name Punch

const PUNCH_SCENE: PackedScene = preload("res://src/player/punch.tscn") 

@export var _knockback_strength = 500.0
@export var _base_damage = 25.0
@export var _knockback_damage = 50
@export var _lifetime = .1
var damage: Damage
var _counter = 0.0
var starting_position: Vector2

@onready var _spell = $Spell
var _stopped = false
var _ready_to_delete = false

static func new_punch(starting_pos: Vector2, _dir, damage_setup: Damage) -> Punch:
	var punch = PUNCH_SCENE.instantiate()
	punch.starting_position = starting_pos
	punch.damage = damage_setup
	return punch

func _ready():
	damage.damage = _base_damage * damage.bonus
	damage.knockback_damage = _knockback_damage * damage.bonus
	damage.knockback_strength = _knockback_strength
	position = Vector2.ZERO
	global_position = starting_position

func _process(delta: float) -> void:
	if _stopped:
		if _ready_to_delete:
			queue_free()
		return
	_counter += delta
	if _counter > _lifetime:
		_stop()


func _on_hitbox_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		var dir =  body.global_position - global_position
		damage.knockback_direction = dir
		if body.has_method("take_damage"):
			body.take_damage(damage)

func _stop():
	_spell.queue_free()
	_stopped = true

func queue_delete():
	_ready_to_delete = true
