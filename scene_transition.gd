extends CanvasLayer

@onready var color_rect =$BlackScreen

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func fade_out(duration: float=.5) -> void:
	var tween = create_tween()
	tween.tween_property(color_rect, "modulate:a", 1.0, duration)
	await tween.finished
	
func fade_in(duration: float=.5) -> void:
	color_rect.modulate.a = 1
	var tween = create_tween()
	tween.tween_property(color_rect, "modulate:a", 0.0, duration)
	await tween.finished

	
func transition_to_scene(target_scene_path: String, out_duration: float = .5, in_duration:float=.5) -> void:
		await fade_out(out_duration)
		get_tree().change_scene_to_file(target_scene_path)
		await fade_in(in_duration)
		pass
	
