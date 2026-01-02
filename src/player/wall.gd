extends Node2D
class_name Wall

const WALL_SCENE: PackedScene = preload("res://src/player/wall.tscn")

var lifetime = TempoManager.get_tempo_time()*4
var counter = 0.0
var direction: Vector2
var starting_position: Vector2

@onready var spell: StaticBody2D = $Spell
@onready var icon = $Icon
var stopped = false
var ready_to_delete = false
var damage: Damage

static func new_wall(starting_pos: Vector2, dir: Vector2, damage_setup: Damage) -> Wall:
	var wall = WALL_SCENE.instantiate()
	wall.direction = dir
	wall.starting_position = starting_pos
	wall.damage =  damage_setup
	return wall

func _ready():
	lifetime = lifetime * damage.bonus
	icon.visible = false
	global_position = starting_position
	look_at(direction + global_position)

func _process(delta: float) -> void:
	if stopped:
		if ready_to_delete:
			queue_free()
		return
	counter += delta
	if(counter >= lifetime):
		_stop()

func _stop():
	spell.queue_free()
	stopped = true
	icon.visible = true

func queue_delete():
	ready_to_delete = true
