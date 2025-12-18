# Player.gd
extends CharacterBody3D
class_name Player

@onready var model: PlayerModel = $Model
@onready var visuals: PlayerVisuals = $Visuals
@onready var input_gatherer: InputGatherer = $Input
@onready var camera_mount: Node3D = $CameraMount


func _ready() -> void:
	visuals.accept_model(model)
	model.animation_player.play("Idle")

func _physics_process(delta: float) -> void:
	var input = input_gatherer.gather_input()
	model.update(input, delta)
