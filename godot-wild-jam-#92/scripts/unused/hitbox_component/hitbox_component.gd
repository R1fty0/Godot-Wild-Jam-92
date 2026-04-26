extends Area3D
class_name HitboxComponent

## NOTE: attach a collision shape component to this thing for it to function. 

## Reference to health component 
@export var health_component: HealthComponent

func _ready() -> void:
	# Throw an error if no health component attached. 
	if health_component == null:
		push_error("No health component is assigned to a hitbox attached to this parent: " + get_parent().name)
	area_entered.connect(_on_area_entered)

## Deal damage to the health component if an attack component collides with the hitbox
func _on_area_entered(area: Area3D) -> void:
	if area is AttackComponent:
		health_component.take_damage(area.damage)
