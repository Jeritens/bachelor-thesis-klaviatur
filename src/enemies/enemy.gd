extends CharacterBody2D
class_name Enemy

const ENEMY_SCENE: PackedScene = preload("res://src/enemies/enemy.tscn")

var health = 100.0
var _damage = 50.0
var _speed = 50.0
var points = 10
@onready var _player = get_tree().get_first_node_in_group("player")
var _is_pushed = false
var _push_velocity = Vector2.ZERO
var _push_timer = 0.0
var _knockback_damage = 0.0
var _speed_modifier = 1.0
var _slow_timer = 1.0

var is_speed: bool
var is_tank: bool
var is_shield: bool
var immunity: Notes.Action
@export var immunity_color = [Color.BLUE, Color.GREEN, Color.YELLOW, Color.ORANGE, Color.RED, Color.LIGHT_BLUE, Color.PURPLE]

@onready var _animated_base: AnimatedSprite2D = $AnimatedBase
@onready var _animated_shield: AnimatedSprite2D = $AnimatedShield
@onready var _animated_speed: AnimatedSprite2D = $AnimatedSpeed
@onready var _health_bar: ProgressBar = $HealthBar

@onready var direction_change_speed = TempoManager.get_tempo_time()*2
@onready var direction_change_time = TempoManager.get_tempo_time()*4
var _direction := Vector2.ZERO
var _old_direction := Vector2.ZERO
var _new_direction := Vector2.ZERO
var _movement_counter := 0.0
@onready var timer := Timer.new()

@onready var _audio = $AudioDamage
@onready var _floating_text = $FloatingTextManager

static func new_enemy(pos: Vector2, tank: bool = false, speed: bool = false, shield: bool = false, health_mult: float = 1.0) -> Enemy:
	var enemy = ENEMY_SCENE.instantiate()
	enemy.health = enemy.health * health_mult
	enemy.is_speed = speed
	enemy.is_tank = tank
	enemy.is_shield = shield
	enemy.global_position = pos
	return enemy

func _ready():
	if is_speed:
		_speed = _speed * 2
		points += 5
		_animated_speed.visible = is_speed
	if is_shield:
		immunity = randi()%(Notes.Action.size()-1) as Notes.Action #-1 size because clear action
		if immunity == Notes.Action.WALL:
			set_collision_mask_value(4, false)
		_animated_shield.modulate = immunity_color[immunity]
		points += 5
		_animated_shield.visible = is_shield
	if is_tank:
		health = health * 2
		points += 5
		_animated_base.play("tank")
		_animated_speed.play("tank")
		_animated_shield.play("tank")

	_health_bar.max_value = health
	_health_bar.value = health
	timer.wait_time = (TempoManager.get_tempo_time() * 0.2)
	timer.one_shot = true
	timer.timeout.connect(func():_animated_base.modulate= Color.WHITE  )
	add_child(timer)


func _physics_process(delta: float) -> void:
	var scaled_delta = delta * TempoManager.get_tempo_scale()
	if _slow_timer > 0:
		_slow_timer -= delta
		if _slow_timer <= 0:
			_speed_modifier = 1.0

	if _is_pushed:
		velocity = _push_velocity
		_push_timer -= scaled_delta 
		if _push_timer <= 0:
			_is_pushed = false
			set_collision_mask_value(1,false)
	else:
		_calculate_movement_direction(delta)
		velocity = _direction.normalized() * _speed * _speed_modifier * TempoManager.get_tempo_scale()

	move_and_slide()


func _calculate_movement_direction(delta: float):
	_movement_counter += delta
	var player_direction =_player.global_position - global_position
	if not get_viewport_rect().has_point(global_position):
		_direction = player_direction
		_old_direction = _direction 
		_new_direction = _direction 
		return

	if _movement_counter >= direction_change_time:
		_movement_counter = 0.0
		_old_direction = _direction
		_new_direction =  Vector2.from_angle(randf_range(0.0, 2*PI))
		# _new_direction = Vector2(randf_range(-1,1),randf_range(-1, 1)).normalized()
		var weighted_rotatition_to_player = randf_range(0.4,0.7)
		var angle = _new_direction.angle_to(player_direction) * weighted_rotatition_to_player
		_new_direction = _new_direction.rotated(angle)

	if _movement_counter < direction_change_speed:
		_direction = _old_direction.slerp(_new_direction, _movement_counter /direction_change_speed).normalized()


func take_damage(damage: Damage):
	if is_shield:
		if damage.source == immunity:
			_floating_text.show_value("blocked")
			return
	if damage.source == Notes.Action.PUNCH:
		_knockback_damage = damage.knockback_damage
		_push_velocity = damage.knockback_direction.normalized() * damage.knockback_strength
		_is_pushed = true
		set_collision_mask_value(1, true)
		_push_timer = TempoManager.get_tempo_time()
	if damage.source == Notes.Action.CROWD_CONTROL:
		_floating_text.show_value("slowed")
		_speed_modifier = damage.slow_speed_mult
		_slow_timer = damage.slow_duration

	if damage.damage > 0:
		_floating_text.show_value(str(int(damage.damage)))

	health -= damage.damage
	_health_bar.value = health
	_animated_base.modulate = Color(1, 0.4, 0.4, 1)
	timer.start()
	if not _audio.playing:
		_audio.play()
	if health <= 0:
		GameManager.add_score(points * damage.bonus)
		get_tree().create_timer(TempoManager.get_tempo_time()*0.2).timeout.connect(func(): queue_free())

	
func _take_damage(amount: float):
	health -= amount
	_health_bar.value = health
	_floating_text.show_value(str(int(amount)))
	_animated_base.modulate = Color(1, 0.4, 0.4, 1)
	timer.start()
	# if not _audio.playing:
	# 	_audio.play()
	if health <= 0:
		GameManager.add_score(points)
		get_tree().create_timer(TempoManager.get_tempo_time()*0.2).timeout.connect(func(): queue_free())


func _on_hitbox_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.take_damage(_damage)
		queue_free()
	if body.is_in_group("enemy"):
		if _is_pushed:
			_is_pushed = false
			set_collision_mask_value(1,false)
			_take_damage(_knockback_damage)
