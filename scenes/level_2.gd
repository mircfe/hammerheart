extends Node2D
@export var level_data: LevelData
@onready var door_exit: Area2D = $DoorExit
@onready var player: CharacterBody2D = $Player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#Check if level_data isn't null
	if level_data == null:
		push_error("Level2: level_data non assegnato nell'Inspector.")
		return
	GameManager.load_level(level_data)
	door_exit.open_door.connect(_on_player_exit)

func _on_player_exit() -> void:
	player.exit_door = true
	player._set_anim("door_in")
	
