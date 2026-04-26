extends Spell
class_name FreezeSpell

# NOTE:
# Spell ticking doesn't apply to this spell. 

func _ready() -> void:
	super._ready()
	spell_placed.connect(_apply_freeze)
	spell_removed.connect(_remove_freeze)
	apply_spell_effect.connect(_apply_freeze)
	body_entered.connect(_apply_freeze)

func _apply_freeze() -> void:
	# Freeze enemies in place.  
	for body in bodies_in_area:
		print(body)
		if body is Enemy:
			body.can_move = false

func _remove_freeze() -> void: 
	# Unfreeze enemies. 
	for body in bodies_in_area:
		if body is Enemy:
			body.can_move = true
