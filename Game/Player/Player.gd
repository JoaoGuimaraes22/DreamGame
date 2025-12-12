extends CharacterBody3D

@onready var model: PlayerModel = $Model
@onready var visuals: PlayerVisuals = $Visuals

func _ready() -> void:
	visuals.accept_model(model)
	model.animation_player.play("Running_1")
