extends Sprite2D
class_name Checker

var CHECKER_MOVE_PREVIEW: PackedScene = preload("res://checker_move_preview.tscn")

var chess_board: TileMapLayer

func set_position_on_board(
	in_pos: Vector2i,
	chess_board: TileMapLayer,
) -> void:
	global_position = chess_board.map_to_local(in_pos)


func _ready() -> void:
	pass
	#var position_arr = draw_checker_move_preview(Vector2i(1, 2))
	#for one_pos in position_arr:
		#var new_option = Globals.instantiate_scene_on_level(CHECKER_MOVE_PREVIEW, chess_board.map_to_local(one_pos))
		#
#func draw_checker_move_preview(relative_position: Vector2i) -> Array[Vector2i]:
	#var checker_move_preview: Sprite2D = CHECKER_MOVE_PREVIEW.instantiate()
	#var checker_map_position = chess_board.local_to_map(global_position)
	#var options: Array[Vector2i] = [];
	#options.append(
		#checker_map_position + Vector2i(-1, -1)
	#)
	#options.append(
		#checker_map_position + Vector2i(1, -1)
	#)
	#return options
