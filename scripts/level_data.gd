class_name LevelData
extends Resource

@export var level_number: int = 1
@export var level_name: String = ""
@export_range(0,99) var total_gems: int = 5
# In the last level is empty
@export_file("*.tscn") var next_level_scene: String = ""
