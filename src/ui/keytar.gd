extends Control
@onready var spell_chain: SpellChain = $Scale/SpellChain
@onready var hearts = [$Scale/Hearts/Heart1, $Scale/Hearts/Heart2, $Scale/Hearts/Heart3 ]
@onready var blink = $Scale/KeytarBlink
@onready var blink_time = TempoManager.get_tempo_time() * 0.2
@onready var timer := Timer.new()

func _ready():
	#TODO find a better solution for player, maybe a global singleton in autoload for easy access
	var player = get_node("../../../../Player")
	player.health_changed.connect(on_health_changed)
	player.spell_manager.spell_chain_changed.connect(on_spell_chain_changed)
	player.spell_manager.beat_played.connect(on_beat_played)
	timer.wait_time = (blink_time)
	timer.one_shot = true
	timer.timeout.connect(func():  blink.visible = false)
	add_child(timer)

func on_spell_chain_changed(spell: Notes.Action):
	if spell == Notes.Action.CLEAR:
		spell_chain.clear_spells()
	else:
		spell_chain.show_spell(spell)

func on_beat_played():
	blink.visible = true
	timer.start()
	


func on_health_changed(health: int):
	for heart in hearts:
		heart.visible = false
	for i in mini(health, 3):
		hearts[i].visible = true	
