# Sprint.gd
extends Move

@export var SPEED : float = 5.0
@export var TURN_SPEED : float = 10.0

func check_relevance(input: InputPackage) -> String:
	if not player.is_on_floor():
		return "midair"
	
	# Jump should be checked BEFORE other transitions!
	if input.actions.has("jump_sprint"):
		return "jump_sprint"
	
	if input.actions.has("jump_run"):
		return "jump_run"
	
	if not input.actions.has("sprint"):
		return "run"
	
	if not input.actions.has("run"):
		return "idle"
	
	return "okay"

func update(input: InputPackage, delta: float) -> void:
	var input_3d = Vector3(input.input_direction.x, 0, input.input_direction.y)
	var camera_relative_direction = (input.camera_basis * input_3d).normalized()
	
	player.velocity.x = camera_relative_direction.x * SPEED
	player.velocity.z = camera_relative_direction.z * SPEED
	
	# Apply gravity
	if not player.is_on_floor():
		player.velocity.y -= gravity * delta
	
	player.move_and_slide()
	
	if camera_relative_direction.length() > 0.1:
		rotate_character_towards(camera_relative_direction, delta)

func rotate_character_towards(direction: Vector3, delta: float) -> void:
	var target_rotation = atan2(-direction.x, -direction.z)
	var current_rotation = player.rotation.y
	var new_rotation = lerp_angle(current_rotation, target_rotation, TURN_SPEED * delta)
	player.rotation.y = new_rotation
