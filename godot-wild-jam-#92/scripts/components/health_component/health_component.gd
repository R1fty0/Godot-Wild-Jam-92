extends Node
class_name HealthComponent

## Emitted when health reaches 0, used to trigger death stuff. 
signal no_health_left 
signal max_health_changed
signal took_damage

@export var starting_health: float = 100
## The node this script removes on death. 
var current_health: float = 100
var damage_multipler: float = 1.0
# Middleman variable for setting health. 
var _max_health: float = 100
var max_health: float:
	# Emit a signal when the furnace's max health is increased
	get:
		return _max_health
	set(value):
		if _max_health == value:
			return
		_max_health = value
		max_health_changed.emit()

func _ready() -> void:
	_max_health = starting_health
	current_health = starting_health
	
func take_damage(amount: float):
	var total_damage = amount * damage_multipler
	if total_damage >= current_health:
		current_health = 0
		no_health_left.emit()
	else:
		current_health -= total_damage
		print("Damage Taken: Raw Damage " + str(amount) + ". Damage X: " + str(damage_multipler) + ".Total Damage: " + str(amount * damage_multipler))
		took_damage.emit()


	
