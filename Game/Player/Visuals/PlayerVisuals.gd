# PlayerVisuals.gd

extends Node3D
class_name PlayerVisuals

@onready var model: PlayerModel
@onready var alpha_joints: MeshInstance3D = $Alpha_Joints
@onready var alpha_surface: MeshInstance3D = $Alpha_Surface

func _process(_delta: float) -> void:
	pass

func accept_model(_model: PlayerModel):
	model = _model
	alpha_joints.skeleton = _model.skeleton.get_path()
	alpha_surface.skeleton = _model.skeleton.get_path()
