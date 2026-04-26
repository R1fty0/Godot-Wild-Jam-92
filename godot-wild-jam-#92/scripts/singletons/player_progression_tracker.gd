extends Node
# Singleton
# TODO: Should rename to energy manager

signal energy_gained
signal energy_lost

var current_energy: float = 1000
const STARTING_ENERGY: float = 1000

func _ready() -> void:
	current_energy = STARTING_ENERGY

func add_energy(amount: float) -> void:
	current_energy += amount
	energy_gained.emit()
	
func remove_energy(amount: float) -> void: 
	var new_energy = current_energy - amount
	if current_energy < 0 or new_energy < 0:
		current_energy = 0.0
		SignalBus.out_of_energy.emit()
		return
	current_energy -= amount
	energy_lost.emit()
