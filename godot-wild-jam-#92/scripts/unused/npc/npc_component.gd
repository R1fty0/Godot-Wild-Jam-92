extends CharacterBody3D
class_name NPCComponent

# TODO: fix this buggy mess. 
###
###var destination = agent.get_next_path_position()

###

## Reference to the nav_agent this script controls.
@export var agent: NavigationAgent3D 
## Set by other scripts.
var move_speed: float = 2.0

## Make the agent move towards a target position. 
func move_to_target(target_position: Vector3, speed: float):
	agent.target_position = target_position
	move_speed = speed
	
func _physics_process(delta: float) -> void:
	# Stop the NPC if it has reached the destination. 
	if agent.is_navigation_finished():
		velocity = Vector3.ZERO
		move_and_slide()
		return
	
	# Apply gravity.
	if velocity.y != 0:
		velocity.y = -9.8 * delta
	
	# Get next path position and direction to it
	var next_pos = agent.get_next_path_position()
	var direction = next_pos - global_position
	
	# Prevent jittery movement
	if direction.length() < 0.1:
		velocity = Vector3.ZERO
		move_and_slide()
		return
	
	# Normalize direction and move NPC
	direction = direction.normalized()
	velocity.x = direction.x * move_speed
	velocity.z = direction.z * move_speed
	move_and_slide()
	
	print("next:", next_pos, " dir_len:", direction.length())

## Stop the agent from moving. 
func stop_agent() -> void:
	agent.set_target_position(global_position)
