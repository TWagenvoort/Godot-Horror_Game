extends Node3D

var story_manager: Node
var game_manager: Node

func _ready():
	# Initialize game systems
	story_manager = get_node_or_null("StoryManager")
	game_manager = get_node_or_null("GameManager")
	
	if story_manager and game_manager:
		print("Game initialized successfully")
		game_manager.start_game()
	else:
		push_error("Missing game managers")
