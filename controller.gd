extends Node2D

var CHECKER_MOVE_PREVIEW: PackedScene = preload("res://checker_move_preview.tscn")
var chess_board: TileMapLayer
@export var checker: Sprite2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	chess_board = get_tree().current_scene.get_child(0)
	checker.global_position = chess_board.map_to_local(Vector2i(3, 4))
	var position_arr = draw_checker_move_preview(Vector2i(1, 2))
	for one_pos in position_arr:
		var new_option = Globals.instantiate_scene_on_level(CHECKER_MOVE_PREVIEW, chess_board.map_to_local(one_pos))
		new_option.z_index = 1

		
func draw_checker_move_preview(relative_position: Vector2i) -> Array[Vector2i]:
	var checker_move_preview: Sprite2D = CHECKER_MOVE_PREVIEW.instantiate()
	print("checker move preview 1", chess_board.local_to_map(global_position))
	var checker_map_position = chess_board.local_to_map(checker.global_position)
	var options: Array[Vector2i] = [];
	options.append(
		checker_map_position + Vector2i(-1, -1)
	)
	options.append(
		checker_map_position + Vector2i(1, -1)
	)
	return options
	# checker_move_preview.global_position = chess_board.map_to_local()
	# get checker position on tilemaplayer (chess board) 
	# set preview position as 


func _process(delta: float) -> void:
	pass
