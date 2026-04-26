extends Spell
class_name FurnaceHeatSpell

@export var damage_per_tick: float = 10.0

func _ready() -> void:
	super._ready()
	apply_spell_effect.connect(_on_apply_spell_effect)

func _on_apply_spell_effect() -> void:
	# Damage every body in the area if they have a health component 
	for body in bodies_in_area:
		var health_component = body.get_node_or_null("HealthComponent") as HealthComponent
		if health_component != null:
			health_component.take_damage(damage_per_tick)

# Called by the furnace when level upgrades. 
func upgrade_spell_radius(new_radius) -> void:
	spell_collider.shape.radius = new_radius
