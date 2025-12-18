# CameraMount.gd
extends Node3D

@onready var player: CharacterBody3D = $".."
@onready var player_camera: Camera3D = $PlayerCamera
@export var is_mouse_captured := true
@export var mouse_sensitivity : float = 0.002
@export var min_pitch : float = -80.0  # How far down you can look (degrees)
@export var max_pitch : float = 80.0   # How far up you can look (degrees)

func _ready() -> void:
	top_level = true
	if is_mouse_captured:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	else:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _process(delta: float) -> void:
	global_position = player.global_position

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("mouse_switch"):
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		else:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		# Horizontal rotation (around player)
		rotate_y(-event.relative.x * mouse_sensitivity)
		
		# Vertical rotation (tilt camera up/down)
		var pitch_change = -event.relative.y * mouse_sensitivity
		player_camera.rotation.x = clamp(
			player_camera.rotation.x + pitch_change,
			deg_to_rad(min_pitch),
			deg_to_rad(max_pitch)
		)
