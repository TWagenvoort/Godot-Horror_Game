extends Node
class_name StoryManager

var story_data: Dictionary = {}
var current_level: int = 0
var game_manager: GameManager

func _ready():
	game_manager = get_parent().get_node_or_null("GameManager")
	load_story_data()

func load_story_data():
	var file_path = "user://story.json"
	if not ResourceLoader.exists(file_path):
		file_path = "res://data/story.json"
	
	if ResourceLoader.exists(file_path):
		var json = JSON.new()
		var file = FileAccess.open(file_path, FileAccess.READ)
		if file:
			var result = json.parse(file.get_as_text())
			if result == OK:
				story_data = json.data
				print("Story loaded successfully")
		else:
			push_error("Failed to parse story JSON")
	else:
		push_error("Story file not found at %s" % file_path)

func load_level(level_index: int):
	current_level = level_index
	
	if "levels" not in story_data or level_index >= story_data["levels"].size():
		push_error("Level %d not found" % level_index)
		return
	
	var level_data = story_data["levels"][level_index]
	print("Loading level: %s" % level_data.get("name", "Unknown"))
	
	# Setup level
	if "description" in level_data:
		print("Level description: %s" % level_data["description"])
	
	# Spawn enemies
	if "enemies" in level_data:
		for enemy_data in level_data["enemies"]:
			spawn_enemy(enemy_data)

func spawn_enemy(enemy_data: Dictionary):
	var enemy_scene = load("res://scenes/enemy.tscn")
	if not enemy_scene:
		push_error("Enemy scene not found")
		return
	
	var enemy = enemy_scene.instantiate()
	get_parent().add_child(enemy)
	
	# Configure enemy from data
	if "position" in enemy_data:
		var pos = enemy_data["position"]
		enemy.global_position = Vector3(pos[0], pos[1], pos[2])
	
	if "health" in enemy_data:
		enemy.max_health = enemy_data["health"]
		enemy.health = enemy_data["health"]
	
	if "damage" in enemy_data:
		enemy.damage = enemy_data["damage"]
	
	if "speed" in enemy_data:
		enemy.chase_speed = enemy_data["speed"]
	
	if "patrol_points" in enemy_data:
		var points = []
		for point in enemy_data["patrol_points"]:
			points.append(Vector3(point[0], point[1], point[2]))
		enemy.patrol_points = points
	
	print("Enemy spawned: %s" % enemy.name)

func get_dialogue(dialogue_id: String) -> String:
	if "dialogues" in story_data and dialogue_id in story_data["dialogues"]:
		return story_data["dialogues"][dialogue_id]
	return ""
