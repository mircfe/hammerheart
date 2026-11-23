extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_start_pressed() -> void:
	GameManager.reset_all()
	get_tree().change_scene_to_file("res://scenes/intro_story.tscn")
	#get_tree().change_scene_to_file("res://scenes/level_2.tscn")


func _on_button_options_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/options_menu.tscn")


func _on_button_exit_pressed() -> void:
	get_tree().quit()
