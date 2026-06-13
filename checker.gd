extends Sprite2D

var CHECKER_MOVE_PREVIEW: PackedScene = preload("res://checker_move_preview.tscn")

func _ready() -> void:
	draw_checker_move_preview(Vector2i(1, 2))

func draw_checker_move_preview(relative_position: Vector2i):
	var checker_move_preview: Sprite2D = CHECKER_MOVE_PREVIEW.instantiate()
	var chess_board: TileMapLayer = get_tree().current_scene
	var checker_map_position = chess_board.map_to_local(global_position)
	print(checker_map_position)
	# checker_move_preview.global_position = chess_board.map_to_local()
	# get checker position on tilemaplayer (chess board) 
	# set preview position as 
