# Idle.gd
extends Move

func check_relevance(input: InputPackage) -> String:
	# Check if we fell off an edge
	if not player.is_on_floor():
		return "midair"
	
	if input.actions.has("run"):
		return "run"
	
	return "okay"

func update(input: InputPackage, delta: float) -> void:
	# Apply gravity
	if not player.is_on_floor():
		player.velocity.y -= gravity * delta
	
	player.move_and_slide()

func on_enter_state() -> void:
	player.velocity = Vector3.ZERO
