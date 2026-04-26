extends Node3D
class_name SpellRadiusUI

@onready var camera = get_viewport().get_camera_3d()

func _process(_delta):
	# Follow the mouse cursor around
	var mouse_pos = get_viewport().get_mouse_position()
	var ray_origin = camera.project_ray_origin(mouse_pos)
	var ray_dir = camera.project_ray_normal(mouse_pos)
	var plane = Plane(Vector3.UP, 0.3)
	var intersection = plane.intersects_ray(ray_origin, ray_dir)
	if intersection:
		global_position = intersection
