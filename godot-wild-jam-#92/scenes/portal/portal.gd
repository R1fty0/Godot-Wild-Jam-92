extends Node3D
class_name Portal

@onready var spawn_point_1: Marker3D = $SpawnPoint1
@onready var spawn_point_2: Marker3D = $SpawnPoint2
@onready var spawn_point_3: Marker3D = $SpawnPoint3

const ENEMY = preload("res://scenes/enemy/enemy.tscn")

func spawn_enemy() -> void:
	# Choose a random spawn point
	var spawn_point = null
	var spawn_point_index = randi_range(1,3)
	if spawn_point_index == 1:
		spawn_point = spawn_point_1
	elif spawn_point_index == 2:
		spawn_point = spawn_point_2
	elif spawn_point_index == 3:
		spawn_point = spawn_point_3
	# Spawn a new enemy
	var new_enemy: CharacterBody3D = ENEMY.instantiate()
	add_child(new_enemy)
	new_enemy.global_position = spawn_point.global_position
	
