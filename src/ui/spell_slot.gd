extends Control
class_name SpellSlot



@onready var spells: Dictionary[Notes.Action, TextureRect] = {
		Notes.Action.ORB: $Orb,
		Notes.Action.PUNCH: $Punch,
		Notes.Action.BEAM: $Beam,
		Notes.Action.WAVE: $Wave,
		Notes.Action.AREA_OF_EFFECT: $AoE,
		Notes.Action.CROWD_CONTROL : $Slow,
		Notes.Action.WALL: $Wall,
}

func clear():
	for spell in spells:
		spells[spell].visible = false
	
func show_spell(spell: Notes.Action):
	if spell < 0:
		return 
	spells[spell].visible = true
