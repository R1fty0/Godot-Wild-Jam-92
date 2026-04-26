extends State
class_name EnemyMove

@onready var enemy_navmesh_agent: NPCComponent = $"../.."
@export var move_speed: float = 4.0

func enter_state():
	print("moving to furnace")
	# Get furnace position in world
	var furnace_pos = get_tree().get_first_node_in_group("furnace").global_position
	# Tell NPC component to move to that position
	enemy_navmesh_agent.move_to_target(furnace_pos, move_speed)
