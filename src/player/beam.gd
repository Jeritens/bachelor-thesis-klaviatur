extends Node2D

class_name Beam

const BEAM_SCENE: PackedScene = preload("res://src/player/beam.tscn")
const RAY_LENGTH = 2000.0


@export var _damage_max = 75.0
@export var _damage_min = 25.0
@export var _fade_time = 0.1
var _duration: float
var target: Node2D
var _counter = 0.0
var origin_node: Node2D
var _start_position: Vector2
var _target_position: Vector2

@onready var _spell:Line2D = $Spell
@onready var _icon = $Icon
@onready var _audio = $AudioStreamPlayer2D
var _stopped = false
var _ready_to_delete = false
var damage:Damage

var _damage_timer : float = 0.0
var _real_global_position := Vector2.ZERO


static func new_beam(origin: Node2D, tar: Node2D , damage_setup: Damage):
	var beam = BEAM_SCENE.instantiate()
	beam.target = tar
	beam.origin_node = origin
	beam.damage = damage_setup
	return beam

func _ready():
	_icon.visible=false
	position = Vector2.ZERO
	global_position = origin_node.global_position
	_spell.global_position = Vector2.ZERO
	_spell.add_point(Vector2.ZERO)
	_spell.add_point(Vector2.ZERO)

	var tween = get_tree().create_tween()
	_spell.width = 1
	tween.tween_property(_spell, "width", 5, _fade_time)

	_duration =  60.0 / TempoManager.get_tempo() 


func _process(delta: float):
	if _stopped:
		if _ready_to_delete:
			queue_free()
		return
	_spell.global_position = Vector2.ZERO
	_counter += delta
	if _counter > _duration:
		_stop()
		return
	if origin_node:
		_start_position = origin_node.global_position
	_spell.points[0]= _start_position
	var ray_end = _get_ray_end()
	var space_state = get_world_2d().direct_space_state
	var query = PhysicsRayQueryParameters2D.create(_start_position, ray_end)
	query.exclude = [self, _spell]
	query.collision_mask = 1
	var result = space_state.intersect_ray(query)

	if  result.is_empty():
		_spell.points[1] = ray_end 
		global_position = _real_global_position
		return

	_spell.points[1]= result.position
	global_position = result.position
	_real_global_position = result.position

	if result.collider.has_method("take_damage"):
		var distance = (_spell.points[1] - _spell.points[0]).length()
		var range_max_damage = RAY_LENGTH/2
		var damage_scale = minf(1, distance/range_max_damage) 
		var damage_amount = damage_scale * (_damage_max - _damage_min) + _damage_min
		var dps = damage_amount / _duration

		_damage_timer += delta
		if _damage_timer >= TempoManager.get_tempo_time()/4:
			damage.damage = dps * _damage_timer * damage.bonus
			result.collider.take_damage(damage)
			_damage_timer = 0

func _get_ray_end() -> Vector2:
	if  target:
		_target_position = target.global_position
	elif not _target_position:
		_target_position = _start_position +  Vector2.from_angle(randf() * 360).normalized()
		_real_global_position = _target_position
	return _start_position + (_target_position - _start_position).normalized() * RAY_LENGTH  

func _stop():
	var tween = get_tree().create_tween()
	tween.tween_property(_spell, "width", 1, _fade_time)
	tween.tween_callback(_spell.queue_free)
	_stopped = true
	_icon.visible=true
	_audio.stop()


func queue_delete():
	_ready_to_delete = true
