# HumanoidStates.gd
extends Node
class_name HumanoidStates

var player : CharacterBody3D
var animator : AnimationPlayer
var moves : Dictionary = {}  # { "idle": Idle instance, "run": Run instance, ... }
var area_awareness: AreaAwareness

func accept_moves():
	for child in get_children():
		if child is Move:
			moves[child.move_name] = child
			child.player = player  # Inject player references
			child.animator = animator
			child.area_awareness = area_awareness
			
			
