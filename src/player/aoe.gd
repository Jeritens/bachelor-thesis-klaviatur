extends Node2D
class_name AoE

const AOE_SCENE: PackedScene = preload("res://src/player/aoe.tscn") 

@export var base_damage = 40.0
@export var damage_per_target = 5.0
@export var lifetime = .2
var counter = 0.0
var has_casted = false
var is_ready = false
var starting_position

@onready var spell = $Spell
@onready var icon = $Icon
var stopped = false
var ready_to_delete = false
var damage: Damage



static func new_aoe(starting_pos: Vector2, damage_setup: Damage) -> AoE:
	var aoe= AOE_SCENE.instantiate()
	aoe.starting_position = starting_pos
	aoe.damage = damage_setup
	return aoe

func _ready():
	spell.scale = Vector2(damage.bonus, damage.bonus)
	global_position = starting_position
	icon.visible = false


func _process(delta: float) -> void:
	if stopped:
		if ready_to_delete:
			queue_free()
		return 
	counter += delta
	if counter > lifetime:
		_stop()


func _physics_process(_delta: float) -> void:
	if is_ready and not has_casted:
		cast()
	else:
		is_ready = true

func cast():
	has_casted = true
	var bodies = spell.get_overlapping_bodies()
	var enemies = []
	for body in bodies:
		if body.is_in_group("enemy"):
			if body.has_method("take_damage"):
				enemies.append(body)

	for enemy in enemies:
		if enemy.has_method("take_damage"):
			damage.damage = (base_damage + enemies.size() * damage_per_target)* damage.bonus
			enemy.take_damage(damage)
	

func _stop():
	spell.queue_free()
	stopped = true
	icon.visible = true

func queue_delete():
	ready_to_delete = true



