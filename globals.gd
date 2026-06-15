extends Node

func instantiate_scene_on_level(scene: PackedScene, position: Vector2) -> Node:
		var node = scene.instantiate()
		var main = get_tree().current_scene
		node.global_position = position
		main.add_child(node)
		node.visible = true
		print(node)
		return node
