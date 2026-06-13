extends TileMapLayer

@export var checker: Sprite2D

#func _ready() -> void:
	#print(checker.global_position)
#func _physics_process(delta: float) -> void:
	#print(local_to_map(get_global_mouse_position()))
