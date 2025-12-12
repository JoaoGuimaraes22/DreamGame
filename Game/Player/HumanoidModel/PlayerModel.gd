extends Node3D
class_name PlayerModel

@onready var player : CharacterBody3D = $".."
@onready var skeleton: Skeleton3D = %GeneralSkeleton
@onready var animation_player: AnimationPlayer = $AnimationPlayer
