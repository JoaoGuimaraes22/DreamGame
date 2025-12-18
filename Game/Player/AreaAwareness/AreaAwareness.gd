# AreaAwareness.gd
extends Node
class_name AreaAwareness

var last_pushback_vector : Vector3
var last_input_package : InputPackage

@onready var downcast: RayCast3D = $Downcast

func get_floor_distance() -> float:
	if downcast.is_colliding():
		return downcast.global_position.distance_to(downcast.get_collision_point())
	return 0
