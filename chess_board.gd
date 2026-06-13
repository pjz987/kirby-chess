extends TileMapLayer

@export var checker: Sprite2D


func _ready() -> void:
	checker.global_position = map_to_local(Vector2i(5, 6))
	
#func _physics_process(delta: float) -> void:
	#print(local_to_map(get_global_mouse_position()))
