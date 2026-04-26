extends MarginContainer
class_name GameActionButtons


func _on_upgrade_furnace_pressed() -> void:
	SignalBus.furnace_upgraded.emit()

func _on_cast_fire_spell_pressed() -> void:
	pass # Replace with function body.

func _on_cast_freeze_spell_pressed() -> void:
	pass # Replace with function body.

func _on_cast_damage_amp_spell_pressed() -> void:
	pass # Replace with function body.
