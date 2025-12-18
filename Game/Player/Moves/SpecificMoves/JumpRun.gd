# JumpRun.gd
extends Move

@export var SPEED : float = 3.0
@export var JUMP_FORCE : float = 5.0

const TRANSITION_TIMING : float = 0.2  # When to switch to midair

var time_in_state : float = 0.0

func check_relevance(input: InputPackage) -> String:
	if time_in_state > TRANSITION_TIMING:
		return "midair"
	
	return "okay"

func update(input: InputPackage, delta: float) -> void:
	time_in_state += delta
	
	# Apply gravity
	player.velocity.y -= gravity * delta
	player.move_and_slide()

func on_enter_state() -> void:
	time_in_state = 0.0
	# Keep horizontal velocity, add vertical jump
	player.velocity.y = JUMP_FORCE
