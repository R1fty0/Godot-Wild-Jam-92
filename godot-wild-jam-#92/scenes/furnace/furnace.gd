extends StaticBody3D
class_name Furnace

var current_upgrade_level: FurnaceUpgradeLevel = FurnaceUpgradeLevel.LEVEL1

@export_group("Furnace Level Stats")
@export_subgroup("Level 1")
## How much energy it costs to upgrade to Level 1. 
@export var level1upgrade_cost: float = 0.0
@export var level1max_hp: float = 100
@export var level1aoe_damage: float = 10.0
@export var level1aoe_radius: float = 1.5
@export var level1energy_cost: float = 5.0
@export var level1hp_regen: float = 5.0
@export_subgroup("Level 2")
## How much energy it costs to upgrade to Level 2. 
@export var level2upgrade_cost: float = 100.0
@export var level2max_hp: float = 200
@export var level2aoe_damage: float = 10.0
@export var level2aoe_radius: float = 2.5
@export var level2energy_cost: float = 15.0
@export var level2hp_regen: float = 10.0
@export_subgroup("Level 3")
## How much energy it costs to upgrade to Level 3. 
@export var level3upgrade_cost: float = 200.0
@export var level3max_hp: float = 300
@export var level3aoe_damage: float = 10.0
@export var level3aoe_radius: float = 3.5
@export var level3energy_cost: float = 30.0
@export var level3hp_regen: float = 20.0
@export_subgroup("Level 4")
## How much energy it costs to upgrade to Level 4. 
@export var level4upgrade_cost: float = 300.0
@export var level4max_hp: float = 400
@export var level4aoe_damage: float = 10.0
@export var level4aoe_radius: float = 4.5
@export var level4energy_cost: float = 55.0
@export var level4hp_regen: float = 30.0

enum FurnaceUpgradeLevel
{
	LEVEL1,
	LEVEL2,
	LEVEL3,
	LEVEL4,
}

@onready var furnace_heat_spell: FurnaceHeatSpell = $FurnaceHeatSpell
@onready var health_component: HealthComponent = $HealthComponent
@onready var energy_drain_timer: Timer = $EnergyDrainTimer
@onready var health_regen_timer: Timer = $HealthRegenTimer

var current_max_hp: float = 1.0
var current_aoe_damage: float = 1.0
var current_aoe_radius: float = 1.0
var current_energy_cost: float = 1.0
var current_hp_regen: float = 1.0
var next_upgrade_cost: float = 1.0

func _ready() -> void:
	_set_upgrade_level_stats(current_upgrade_level)
	_apply_furnace_level_stats()
	SignalBus.furnace_hit.connect(_on_furnace_hit)
	SignalBus.furnace_upgraded.connect(_upgrade_furnace_level)
	health_regen_timer.timeout.connect(_regen_health)
	energy_drain_timer.timeout.connect(_on_energy_drain_timer_timeout)
	energy_drain_timer.start()
	health_regen_timer.start()
	
func _apply_furnace_level_stats() -> void: 
	# Set max hp
	health_component.max_health = current_max_hp
	# Set aoe damage
	furnace_heat_spell.damage_per_tick = current_aoe_damage
	# Set aoe radius
	furnace_heat_spell.upgrade_spell_radius(current_aoe_radius)
	# Set energy cost
	ProgressionManager.furnace_energy_cost = current_energy_cost
	# Set hp regen
	# already done in upgrade function
	
func _on_furnace_hit(damage: float) -> void:
	health_component.take_damage(damage) 

# Drain energy every second. 
func _on_energy_drain_timer_timeout() -> void:
	PlayerProgressionManager.remove_energy(ProgressionManager.furnace_energy_cost)
	
func _upgrade_furnace_level() -> void:
	if current_upgrade_level == FurnaceUpgradeLevel.LEVEL4:
		return
	if PlayerProgressionManager.current_energy < next_upgrade_cost:
		return
	PlayerProgressionManager.remove_energy(next_upgrade_cost)
	match current_upgrade_level:
		FurnaceUpgradeLevel.LEVEL1:
			# Upgrade to Level 2
			current_upgrade_level = FurnaceUpgradeLevel.LEVEL2
		FurnaceUpgradeLevel.LEVEL2:
			# Upgrade to Level 3
			current_upgrade_level = FurnaceUpgradeLevel.LEVEL3
		FurnaceUpgradeLevel.LEVEL3:
			# Upgrade to Level 4
			current_upgrade_level = FurnaceUpgradeLevel.LEVEL4
		FurnaceUpgradeLevel.LEVEL4:
			# Already max level. 
			return 
	# Set furnace stat changes.
	_set_upgrade_level_stats(current_upgrade_level)
	# Apply furnace stat changes.
	_apply_furnace_level_stats()

func _set_upgrade_level_stats(upgrade_level: FurnaceUpgradeLevel):
	match upgrade_level:
		FurnaceUpgradeLevel.LEVEL1:
			current_max_hp = level1max_hp
			current_aoe_damage = level1aoe_damage
			current_aoe_radius = level1aoe_radius
			current_energy_cost = level1energy_cost
			current_hp_regen = level1hp_regen
			next_upgrade_cost = level2upgrade_cost
		FurnaceUpgradeLevel.LEVEL2:
			current_max_hp = level2max_hp
			current_aoe_damage = level2aoe_damage
			current_aoe_radius = level2aoe_radius
			current_energy_cost = level2energy_cost
			current_hp_regen = level2hp_regen
			next_upgrade_cost = level3upgrade_cost
		FurnaceUpgradeLevel.LEVEL3:
			current_max_hp = level3max_hp
			current_aoe_damage = level3aoe_damage
			current_aoe_radius = level3aoe_radius
			current_energy_cost = level3energy_cost
			current_hp_regen = level3hp_regen
			next_upgrade_cost = level4upgrade_cost
		FurnaceUpgradeLevel.LEVEL4:
			current_max_hp = level4max_hp
			current_aoe_damage = level4aoe_damage
			current_aoe_radius = level4aoe_radius
			current_energy_cost = level4energy_cost
			current_hp_regen = level4hp_regen
			next_upgrade_cost = 0.0

# Regenerate furnace health every second
func _regen_health() -> void:
	health_component.current_health = min(
		health_component.current_health + current_hp_regen,
		health_component.max_health
	)
