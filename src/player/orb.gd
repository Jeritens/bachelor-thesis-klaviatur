extends Node2D
class_name Orb

const ORB_SCENE: PackedScene = preload("res://src/player/orb.tscn")

@export var base_damage = 50.0
@onready var spell = $Spell
@onready var icon = $Icon
var damage: Damage

var speed: float = 500
@onready var _min_speed = 300 * TempoManager.get_tempo_scale()
var lifetime: float
var target = Node2D
var counter = 0.0
var direction: Vector2
var start_position
var stopped = false
var ready_to_delete = false
var ignore: Array[Node2D] = []


static func new_orb(start_pos: Vector2, tar: Node2D, duration: float, ignore_targets: Array[Node2D], damage_setup: Damage) -> Orb:
	var orb = ORB_SCENE.instantiate()
	orb.target = tar
	orb.start_position = start_pos
	orb.lifetime = duration
	orb.ignore = ignore_targets
	orb.damage = damage_setup
	return orb

func _ready():
	print(Time.get_ticks_msec())
	damage.damage = base_damage * damage.bonus
	position = Vector2.ZERO
	icon.visible= false
	global_position = start_position


func _process(delta: float) -> void:
	if stopped:
		if ready_to_delete:
			queue_free()
		return
	lifetime -=delta
	if lifetime <= 0:
		_stop()
	if target:
		direction = target.global_position - global_position
		var distance = global_position.distance_to(target.global_position)
		speed = max(distance / lifetime, _min_speed)
	elif not direction:
		direction = Vector2.from_angle(randf()*360)
	global_position = global_position + (direction.normalized() * delta * speed)


func _stop():
	spell.queue_free()
	stopped = true
	icon.visible = true

func queue_delete():
	ready_to_delete = true


func _on_spell_body_entered(body: Node2D) -> void:
	if ignore.has(body):
		return
	if body.is_in_group("enemy"):
		if body.has_method("take_damage"):
			body.take_damage(damage)
			_stop()
