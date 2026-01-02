extends Node2D

@onready var _spawners = get_tree().get_nodes_in_group("spawn")
@onready var _right_spawners = get_tree().get_nodes_in_group("right")
@onready var _left_spawners = get_tree().get_nodes_in_group("left")
var _last_spawner
var _last_spawn_side
var _counter = 0.0
var _wave := 0
var _credit := 4
var _delta_spawn_time := 0.0
var _spawn_location_method: SpawnLocation 
var _spawn_intervall_method: SpawnIntervall

@export var starting_credit := 4
@export var credit_gain := 1

var _enemy_perk_weights: Dictionary[EnemyPerk, float]={EnemyPerk.TANK: 0.4, EnemyPerk.SPEED: 0.3, EnemyPerk.SHIELD: 0.3}
var _amount_perk_weights: Array[float]=[1.0, 0.0, 0.0, 0.0]


enum SpawnLocation{
	RANDOM,
	SINGLE_POINT,
	ONE_SIDE,
	ALTERNATING_SIDE,
}

enum Side{
	LEFT,
	RIGHT
}

enum SpawnIntervall{
	SEQUENZ,
	GROUP
}

enum EnemyPerk{
	TANK,
	SPEED,
	SHIELD,
}

func _ready() -> void:
	_credit = starting_credit
	var measure_time =  TempoManager.get_tempo_time() * 4
	_delta_spawn_time = measure_time
	_wave_cleared()


func _process(delta: float) -> void:
	if _credit <= 0:
		if get_tree().get_node_count_in_group("enemy") == 0:
			_wave_cleared()
		else:
			return

	
	_counter -= delta
	if _counter <= 0:
		var credit_used = _spawn(_credit)
		_credit -= credit_used
		_counter = _delta_spawn_time * credit_used

func _wave_cleared():
	_wave += 1
	_credit = starting_credit + credit_gain * (_wave -1)
	_counter = 0
	_increase_difficulty()
	_last_spawner = null
	_last_spawn_side = null
	GameManager.set_wave(_wave)

func _increase_difficulty():
	_spawn_intervall_method = randi() % SpawnIntervall.size() as SpawnIntervall
	_spawn_location_method = randi() % SpawnLocation.size()  as SpawnLocation
	if _wave >= 2:
		_amount_perk_weights = [0.9, 0.1, 0.0, 0.0]
	if _wave >= 3:
		_amount_perk_weights = [0.8, 0.2, 0.0, 0.0]
	if _wave >= 5:
		_amount_perk_weights = [0.4, 0.5, 0.1,0.0]
	if _wave >= 10:
		_amount_perk_weights = [0.2,  0.4, 0.3, 0.1]
	if _wave >= 15:
		_amount_perk_weights = [0.1, 0.3, 0.4, 0.2]
	if _wave >= 20:
		_amount_perk_weights = [0.0, 0.1, 0.6, 0.3]
	if _wave >= 25:
		_amount_perk_weights = [0.0, 0.1,  0.5, 0.4]
	if _wave >= 30:
		_amount_perk_weights = [0.0, 0.0,  0.3, 0.7]




func _spawn(available_credit: int) -> int:
	var credit_used = 0
	var amount = 1
	if _spawn_intervall_method == SpawnIntervall.GROUP:
		amount = 3 + randi_range(0,int(_wave/5.0))
	for i in amount:
		var location = _get_location()
		var perks = _get_enemy_perks(available_credit - credit_used)
		_spawn_enemy(perks, location)

		# credit_used += 1 + perks.size()
		credit_used += 1
		if credit_used >= available_credit:
			break
	return credit_used

func _spawn_enemy(perks, location: Vector2):
	var enemy = Enemy.new_enemy(location, perks.has(EnemyPerk.TANK), perks.has(EnemyPerk.SPEED), perks.has(EnemyPerk.SHIELD))
	add_child(enemy)


func _get_enemy_perks(max_perks: int):
	var perks = []
	var amount = 0

	var rand = randf()
	var acc = 0.0
	for weight in _amount_perk_weights:
		acc += weight
		if rand <= acc:
			break
		amount +=1
	amount = min(max_perks, amount)
	for i in amount:
		var sum = 1.0
		var filtered_weights = _enemy_perk_weights.duplicate()
		for perk in perks:
			sum -= _enemy_perk_weights[perk]
			filtered_weights.erase(perk)
		rand = randf_range(0, sum)
		acc = 0.0
		for perk in filtered_weights:
			acc += _enemy_perk_weights[perk]
			if rand <= acc:
				perks.push_back(perk)
				break
	return perks
	
func _get_location():
	var location
	match _spawn_location_method:
		SpawnLocation.RANDOM:
			location = _spawners[randi_range(0,_spawners.size()-1)]
		SpawnLocation.SINGLE_POINT:
			if _last_spawner == null:
				_last_spawner = _spawners[randi_range(0,_spawners.size()-1)]
			location = _last_spawner
		SpawnLocation.ONE_SIDE:
			if _last_spawn_side == null:
				_last_spawn_side = randi_range(0, Side.size() -1)
			match _last_spawn_side:
				Side.LEFT:
					location = _left_spawners[randi_range(0, _left_spawners.size()-1)]
				Side.RIGHT:
					location = _right_spawners[randi_range(0, _right_spawners.size()-1)]
				_:
					location = _right_spawners[randi_range(0, _right_spawners.size()-1)]
		SpawnLocation.ALTERNATING_SIDE:
			if _last_spawn_side == null:
				_last_spawn_side = randi_range(0, Side.size() -1)
			match _last_spawn_side:
				Side.LEFT:
					_last_spawn_side = Side.RIGHT
					location = _right_spawners[randi_range(0, _right_spawners.size()-1)]
				Side.RIGHT:
					_last_spawn_side = Side.LEFT
					location = _left_spawners[randi_range(0, _left_spawners.size()-1)]
		_:
			location = _spawners[randi_range(0,_spawners.size()-1)]

	var location_with_offset = location.global_position +  Vector2(0, randi_range(-100,100))
	return location_with_offset
