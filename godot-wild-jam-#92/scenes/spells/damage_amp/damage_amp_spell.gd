extends Spell
class_name DamageAmpSpell

@export var damage_multiplier: float = 1.25

func _ready() -> void:
	super._ready()
	spell_placed.connect(_apply_amp)
	spell_removed.connect(_remove_amp)
	apply_spell_effect.connect(_apply_amp)
	body_entered.connect(_apply_amp)
	
func _apply_amp() -> void: 
	for body in bodies_in_area:
		var health_component = body.get_node_or_null("HealthComponent") as HealthComponent
		if health_component != null:
			health_component.damage_multipler = damage_multiplier

func _remove_amp() -> void: 
	for body in bodies_in_area:
		var health_component = body.get_node_or_null("HealthComponent") as HealthComponent
		if health_component != null:
			health_component.damage_multipler = 1.0
