extends CharacterBody3D
class_name Enemy

# TODO: make enemy look at furnace using trig

enum State
{
	MOVE,
	ATTACK,
	DIE
}

@onready var health_component: HealthComponent = $HealthComponent
@onready var attack_raycast: RayCast3D = $AttackRaycast
## The time between each enemy attack. 
@export var attack_cooldown: float = 2.0
## How long each attack takes to complete.
@export var attack_duration: float = 0.75

@onready var attack_cooldown_timer: Timer = $AttackCooldownTimer
@onready var attack_duration_timer: Timer = $AttackDurationTimer

@export var speed: float = 2.0
@export var damage: float = 10.0

var furnace_pos: Vector3
var current_state: State = State.MOVE
var can_attack: bool = true
var can_move: bool = true

func _ready() -> void:
	attack_cooldown_timer.wait_time = attack_cooldown
	attack_duration_timer.wait_time = attack_duration
	
	attack_cooldown_timer.timeout.connect(_reset_attack)
	attack_duration_timer.timeout.connect(_end_attack)
	
	# Get furnace position
	var furnace: Node = get_tree().get_first_node_in_group("furnace")
	furnace_pos = furnace.global_position
	
	health_component.no_health_left.connect(trigger_death)

func _physics_process(delta: float) -> void:
	# Stop all movement if the enemy cannot move. 
	if not can_move: 
		velocity = Vector3.ZERO
	
	# Switch from move state to attack state if the furnace is in range of the enemy
	if attack_raycast.is_colliding():
		var collider = attack_raycast.get_collider()
		# Check if we are hitting the furnace.
		if collider is Furnace:
			current_state = State.ATTACK
			
	# Apply gravity 
	if not is_on_floor() and can_move:
		velocity.y += -9.8 * delta
	else:
		velocity.y = 0.0
	
	# State excution
	match current_state:
		State.MOVE:
			if can_move:
				# Get furnace direction
				var furnace_dir = (furnace_pos - global_position).normalized()
				# Move towards furnace
				velocity.x = furnace_dir.x * speed
				velocity.z = furnace_dir.z * speed
			move_and_slide()
		State.ATTACK:
			if can_attack:
				# Start attack
				can_attack = false
				attack_duration_timer.start()
				SignalBus.furnace_hit.emit(damage)
		State.DIE:
			# Add energy to the player's balance. 
			var energy_to_drop = ProgressionManager.energy_per_kill
			PlayerProgressionManager.add_energy(energy_to_drop)
			# Remove enemy from the tree. 
			queue_free()

func _end_attack() -> void:
	# Trigger attack cooldown
	attack_cooldown_timer.start()

func _reset_attack() -> void:
	can_attack = true

func trigger_death() -> void:
	current_state = State.DIE
