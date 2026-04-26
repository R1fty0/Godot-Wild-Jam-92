extends MarginContainer
class_name EnergyCounterUIUpdater

@onready var current_energy_label: Label = $HBoxContainer/CurrentEnergyLabel

func _ready() -> void:
	PlayerProgressionManager.energy_gained.connect(_update_ui)
	PlayerProgressionManager.energy_lost.connect(_update_ui)
	
	
## Updates when the player gains or loses energy. 
func _update_ui() -> void:
	current_energy_label.text = str(PlayerProgressionManager.current_energy)
