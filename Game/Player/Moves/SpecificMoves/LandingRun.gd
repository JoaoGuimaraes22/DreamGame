# LandingRun.gd
extends Move

const TRANSITION_TIMING : float = 0.3

var time_in_state : float = 0.0

func check_relevance(input: InputPackage) -> String:
	# Short landing animation, then back to normal movement
	if time_in_state > TRANSITION_TIMING:
		if input.actions.has("sprint"):
			return "sprint"
		elif input.actions.has("run"):
			return "run"
		else:
			return "idle"
	
	return "okay"

func update(input: InputPackage, delta: float) -> void:
	time_in_state += delta
	
	# Apply gravity (in case we land on edge)
	if not player.is_on_floor():
		player.velocity.y -= gravity * delta
	
	player.move_and_slide()

func on_enter_state() -> void:
	time_in_state = 0.0
