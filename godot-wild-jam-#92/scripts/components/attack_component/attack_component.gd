extends Area3D
class_name AttackComponent

@export var damage: float = 10

func _ready() -> void:
	area_entered.connect(_on_area_entered)
	# Turn off this attack component by default
	monitorable = false
	
func _on_area_entered(_area: Area3D):
	# Turn off the collider on this attack compoenent after it hits a hitbox to prevent a double hit
	set_deferred("monitorable", false) 
	
