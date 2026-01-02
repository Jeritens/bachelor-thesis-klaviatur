class_name  SpellManager
extends Node2D

var _tempo: int
var _half_beat: float
var _spell_chain: Dictionary[Notes.Note, Variant] = {} 
# var _current_spell :Node2D
var targets: Array[Node2D] = []
var spells: Array[Node2D] = []
var input_lock := false
var _counter := 0.0
var prev_counter := 0.0
var spell_in_current_beat: Node2D
var next_input_frame := true
var wall_punch_offset := 50

signal beat_played()
signal spell_chain_changed(next_spell: Notes.Action)

var _accuracy_bonus := 1.0

@onready var _audio = [$MetronomKick, $MetronomHighHat, $MetronomHighHat, $MetronomSnare]
var _play_audio_index = 0
@onready var floating_text = $FloatingTextManager

func _ready():
	_tempo = TempoManager.get_tempo()
	_half_beat = 60.0/_tempo/2

func _process(delta: float) -> void:
	prev_counter = _counter
	_counter += delta

	if prev_counter <= _half_beat and _counter > _half_beat:
		if not spell_in_current_beat:
			_clear_spell_chain()
		if spells.size() >= 4:
			_clear_spell_chain()
		input_lock = false
		spell_in_current_beat = null
	if _counter >= 60.0/_tempo:
		_play_audio()
		beat_played.emit()
		_counter -=  60.0/_tempo

func _play_audio():
	if _play_audio_index  < _audio.size():
		_audio[_play_audio_index].play()
		_play_audio_index += 1


func add_spell_by_note_event(note_event: NoteEvent):
	if _can_cast(note_event):
		_cast_spell(note_event)

func _can_cast(note_event: NoteEvent):
	if input_lock:
		return false 
	if _spell_chain.has(note_event.note):
		if _spell_chain[note_event.note].has(note_event.octave):
			return false
	return true


func _cast_spell(note_event: NoteEvent):
	if _spell_chain.has(note_event.note):
		if _spell_chain[note_event.note].has(note_event.octave):
			push_error("shouldn't be allowed to cast")
		else:
			_spell_chain[note_event.note].push_back(note_event.octave)
	else:
		_spell_chain.set(note_event.note, [note_event.octave])

	spell_chain_changed.emit(note_event.action)
	_timing()
	var damage = Damage.new()
	damage.bonus = _accuracy_bonus
	damage.source = note_event.action

	match note_event.action:
		Notes.Action.ORB:
			_fire_orb(note_event,damage)
		Notes.Action.PUNCH:
			_fire_punch(damage)
		Notes.Action.BEAM:
			_fire_beam(damage)
		Notes.Action.WAVE:
			_fire_wave(damage)
		Notes.Action.AREA_OF_EFFECT:
			_fire_aoe(damage)
		Notes.Action.CROWD_CONTROL:
			_fire_crowd_control(damage)
		Notes.Action.WALL:
			_fire_wall(damage)

func _add_spell(spell: Node2D, target: Node2D = null):
	add_child(spell)
	input_lock = true
	spells.append(spell)
	spell_in_current_beat = spell
	if target:
		targets.append(target)

func _timing():
	var rescale = abs(_counter - _half_beat)
	var offset = abs(rescale - _half_beat)
	var fraction = _half_beat / 8
	if(offset <= fraction ):
		floating_text.show_value_at("perfect!", _get_origin_position(), Color(0.2,1,0.2))
		_accuracy_bonus += 0.3
	elif(offset <= fraction * 2):
		floating_text.show_value_at("good!", _get_origin_position(), Color(0.4,0.4,1))
		_accuracy_bonus += 0.1


func _fire_orb(_note_event: NoteEvent, damage: Damage):
	var target = _find_target(targets)
	var duration = 60.0/_tempo - _counter
	if _counter > _half_beat:
		duration = 60.0/_tempo*2 - _counter
	var new_orb = Orb.new_orb(_get_origin_position(), target, duration, targets.duplicate(), damage)
	_add_spell(new_orb, target)

func _fire_punch(damage: Damage):
	var target = _find_target()
	var target_dir = _find_target_direction(target)
	var starting_position =  global_position + target_dir.normalized()*wall_punch_offset if spells.size() == 0 else _get_origin_position()

	var new_punch = Punch.new_punch(starting_position, target_dir, damage) 
	_add_spell(new_punch)

func _fire_beam(damage: Damage):
	var target = _find_target(targets)
	var new_beam = Beam.new_beam(_get_origin_node(), target, damage)
	_add_spell(new_beam, target)

func _fire_wave(damage:Damage):
	var target = _find_target(targets)
	var new_wave = Wave.new_wave(_get_origin_position(), _find_target_direction(target),damage)
	_add_spell(new_wave, target)

func _fire_aoe(damage: Damage):
	var new_aoe = AoE.new_aoe(_get_origin_position(),damage)
	_add_spell(new_aoe)

func _fire_crowd_control(damage: Damage):
	var new_slow = Slow.new_slow(_get_origin_position(), damage)
	_add_spell(new_slow)

func _fire_wall(damage: Damage):
	var target = _find_target()
	var target_dir = _find_target_direction(target)
	var starting_position =  global_position + target_dir.normalized()*wall_punch_offset if spells.size() == 0 else _get_origin_position()
	var new_wall = Wall.new_wall(starting_position, target_dir, damage)
	# don't add target for wall
	_add_spell(new_wall)

func _find_target(ignore_targetlist: Array[Node2D] = [])-> Node2D:
	var enemies = get_tree().get_nodes_in_group("enemy")
	var filtered_enemies = enemies.filter(func(enemy): return not ignore_targetlist.has(enemy))
	if filtered_enemies.size() == 0:
		return null
	var target = filtered_enemies[0]
	var position_from = _get_origin_position()
	var nearest_distance = position_from.distance_squared_to(target.global_position)
	for enemy in filtered_enemies:
		var distance = position_from.distance_squared_to(enemy.global_position)
		if distance < nearest_distance:
			nearest_distance = distance
			target = enemy
	return target	

func _get_origin_position() -> Vector2:
	if spells.size() == 0:
		return global_position
	var current_spell = spells[-1]
	if not current_spell:
		return global_position
	return current_spell.global_position

func _get_origin_node() -> Node2D:
	if spells.size() == 0:
		return self
	var current_spell = spells[-1]
	if not current_spell:
		return self
	return current_spell


func _find_target_direction(target: Node2D) -> Vector2:
	if target:
		return target.global_position - _get_origin_position()
	else:
		return Vector2.RIGHT

func _clear_spell_chain():
	spell_in_current_beat = null
	for s in spells:
		if s.has_method("queue_delete"):
			s.queue_delete()
	spells = []
	_spell_chain.clear()
	targets = []
	spell_chain_changed.emit(Notes.Action.CLEAR)
	_play_audio_index = 0
	_accuracy_bonus = 1.0
	
