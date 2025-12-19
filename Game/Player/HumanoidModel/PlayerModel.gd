# PlayerModel.gd
extends Node3D
class_name PlayerModel

@onready var player : CharacterBody3D = $".."
@onready var skeleton: Skeleton3D = %GeneralSkeleton
@onready var animation_player: AnimationPlayer = $DEVAnimationPlayer
@onready var moves_container : HumanoidStates = $States
@onready var area_awareness: AreaAwareness = $AreaAwareness
@onready var current_move : Move


func _ready() -> void:
	moves_container.player = player
	moves_container.animator = animation_player
	moves_container.area_awareness = area_awareness
	moves_container.accept_moves()
	current_move = moves_container.moves["idle"]
	current_move.on_enter_state()
	
	print("Available moves: ", moves_container.moves.keys())
	
	
func update(input : InputPackage, delta : float):
	var relevance = current_move.check_relevance(input)
	
	if relevance != "okay":
		switch_to(relevance)

	current_move.update(input, delta)
	
	
func switch_to(state : String):
	print(current_move.move_name + " -> " + state)
	current_move.on_exit_state()
	current_move = moves_container.moves[state]
	current_move.on_enter_state()
