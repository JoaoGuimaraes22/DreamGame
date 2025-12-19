# Move.gd
extends Node
class_name Move

# References (will be injected by container)
var player : CharacterBody3D
var animator : AnimationPlayer
var area_awareness: AreaAwareness

# Identity
@export var move_name : String  # "idle", "run", "sprint"
@export var animation_name : String = ""

var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

func check_relevance(input: InputPackage) -> String:
	return "implement it"

func update(input: InputPackage, delta: float) -> void:
	pass
	

	
func on_enter_state() -> void:
	if animation_name != "" and animator:
		animator.play(animation_name)
	
func on_exit_state() -> void:
	pass

	
func _on_enter_state(input : InputPackage):
	on_enter_state()

func _on_exit_state():
	on_exit_state()
