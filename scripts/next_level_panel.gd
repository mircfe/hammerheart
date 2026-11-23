extends Control



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false
	process_mode = Node.PROCESS_MODE_WHEN_PAUSED


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_continue_pressed() -> void:
	get_tree().paused = false
	#Next level value
	var next_level: String = GameManager.current_level_data.next_level_scene
	GameManager.reset_all()
	if next_level.is_empty():
		get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
		return
	get_tree().change_scene_to_file(next_level)
