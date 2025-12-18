# Midair.gd
extends Move

@export var DELTA_VECTOR_LENGTH = 6
var jump_direction : Vector3
var landing_height := 1.163

func check_relevance(input: InputPackage) -> String:
	
	# Check if we landed
	if player.is_on_floor():
		# Did we land while moving fast?
		var horizontal_velocity = Vector2(player.velocity.x, player.velocity.z)
		if horizontal_velocity.length() > 4.0:
			return "landing_sprint"
		else:
			return "landing_run"
	
	return "okay"

func update(input: InputPackage, delta: float) -> void:
	# Apply gravity
	player.velocity.y -= gravity * delta
	player.move_and_slide()
