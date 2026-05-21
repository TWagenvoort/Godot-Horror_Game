extends Node
class_name GameManager

# Game states
enum GameState { MENU, PLAYING, PAUSED, GAME_OVER, LEVEL_COMPLETE }

var current_state: GameState = GameState.MENU
var current_level: int = 0
var score: int = 0
var health: int = 100

# References
var player: Node3D
var story_manager: Node
var ui_manager: Node

@export var max_health: int = 100
@export var enemy_damage: int = 10

func _ready():
	player = get_tree().root.get_child(0).find_child("Player", true, false)
	story_manager = get_parent().get_node_or_null("StoryManager")
	ui_manager = get_parent().get_node_or_null("UIManager")
	health = max_health

func _process(_delta):
	if Input.is_action_just_pressed("ui_cancel"):
		toggle_pause()

func start_game():
	current_state = GameState.PLAYING
	current_level = 0
	score = 0
	health = max_health
	if story_manager:
		story_manager.load_level(current_level)
	print("Game started!")

func take_damage(amount: int):
	health -= amount
	print("Player took %d damage. Health: %d" % [amount, health])
	if health <= 0:
		game_over()

func add_score(amount: int):
	score += amount
	print("Score: %d" % score)

func toggle_pause():
	if current_state == GameState.PLAYING:
		current_state = GameState.PAUSED
		get_tree().paused = true
		print("Game paused")
	elif current_state == GameState.PAUSED:
		current_state = GameState.PLAYING
		get_tree().paused = false
		print("Game resumed")

func level_complete():
	current_state = GameState.LEVEL_COMPLETE
	current_level += 1
	print("Level completed! Moving to level %d" % current_level)
	if story_manager:
		story_manager.load_level(current_level)

func game_over():
	current_state = GameState.GAME_OVER
	get_tree().paused = true
	print("GAME OVER! Final Score: %d" % score)
