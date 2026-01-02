extends Control
class_name SpellChain

@onready var spell_slots: Array[SpellSlot] =[$SpellSlot1, $SpellSlot2, $SpellSlot3, $SpellSlot4]
var current_index = 0


func show_spell(spell: Notes.Action):
	if current_index >= spell_slots.size():
		return
	spell_slots[current_index].show_spell(spell)
	current_index += 1
	if current_index >= spell_slots.size():
		current_index = spell_slots.size()

func clear_spells():
	current_index = 0
	for slot in spell_slots:
		slot.clear()
