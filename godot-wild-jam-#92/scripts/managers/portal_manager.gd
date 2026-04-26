extends Node
class_name PortalManager

## NOTE: not saved as a scene

@export var time_between_spawns: float = 2.0
@onready var spawn_timer: Timer = $SpawnTimer

@export var portal1: Portal
@export var portal2: Portal
@export var portal3: Portal
@export var portal4: Portal

func _ready() -> void:
	spawn_timer.wait_time = time_between_spawns
	spawn_timer.start()


func _on_spawn_timer_timeout() -> void:
	# Spawn enemies
	portal1.spawn_enemy()
	#portal2.spawn_enemy()
	#portal3.spawn_enemy()
	#portal4.spawn_enemy()
	# Restart timer
	#spawn_timer.start()
	
