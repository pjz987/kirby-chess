extends Node

var pieces: Array[Checker] = []

var checker_positions: Array[Vector2i] = [
	Vector2i(4, 6),
	Vector2i(6, 5),
]

func instantiate_scene_on_level(scene: PackedScene, position: Vector2) -> Node:
		var node = scene.instantiate()
		var main = get_tree().current_scene
		node.global_position = position
		main.add_child(node)
		return node
