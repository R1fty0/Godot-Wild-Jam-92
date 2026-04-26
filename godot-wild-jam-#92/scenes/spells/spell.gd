extends Area3D
class_name Spell

# Renember collison layers. 

signal spell_placed
signal apply_spell_effect
signal spell_removed

@export var time_between_ticks: float = 0.2
@export var spell_radius: float = 3.0
@export var spell_lifetime: float = 10.0

@export var tick_timer: Timer 
@export var lifetime_timer: Timer
@export var spell_collider: CollisionShape3D 

var bodies_in_area: Array[Node3D]

func _ready() -> void:
	# Signal connections
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	# Timer Setup
	tick_timer.wait_time = time_between_ticks
	tick_timer.timeout.connect(_on_tick_timer_timeout)
	lifetime_timer.wait_time = spell_lifetime
	# Change this for when spells become placeable in the world
	lifetime_timer.timeout.connect(_on_spell_lifetime_elasped)
	lifetime_timer.start()
	tick_timer.start()
	# Spell Radius Setup
	spell_collider.shape.radius = spell_radius

func _on_body_entered(body: Node3D) -> void:
	bodies_in_area.append(body)
	
func _on_body_exited(body: Node3D) -> void:
	bodies_in_area.erase(body)

func _on_tick_timer_timeout() -> void:
	apply_spell_effect.emit()

# Remove the spell once the timer has elasped
func _on_spell_lifetime_elasped() -> void:
	spell_removed.emit()
	queue_free()
