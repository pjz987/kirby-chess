extends Node2D

var CHECKER_MOVE_PREVIEW: PackedScene = preload("res://checker_move_preview.tscn")
var CHECKER_SCN: PackedScene = preload("res://checker.tscn")

var chess_board: TileMapLayer

func _ready() -> void:
	chess_board = get_tree().current_scene.get_node("ChessBoard")
	for one_start_pos in Globals.checker_positions:
		var checker = Globals.instantiate_scene_on_level(CHECKER_SCN, chess_board.map_to_local(one_start_pos))
		checker.visible = true
		var position_arr = draw_checker_move_preview(
			checker
		)
		
		for one_pos in position_arr:
			var new_option = Globals.instantiate_scene_on_level(CHECKER_MOVE_PREVIEW, chess_board.map_to_local(one_pos))

func draw_checker_move_preview(
	in_checker: Checker
) -> Array[Vector2i]:
	var checker_move_preview: Sprite2D = CHECKER_MOVE_PREVIEW.instantiate()
	var checker_map_position = chess_board.local_to_map(in_checker.global_position)
	var options: Array[Vector2i] = [];
	options.append(
		checker_map_position + Vector2i(-1, -1)
	)
	options.append(
		checker_map_position + Vector2i(1, -1)
	)
	return options
