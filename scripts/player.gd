extends CharacterBody3D
class_name Player

# Movement
@export var speed: float = 5.0
@export var sprint_speed: float = 8.0
@export var acceleration: float = 0.15
@export var air_resistance: float = 0.05

# Camera
@export var mouse_sensitivity: float = 0.003
@export var fov: float = 75.0
@onready var camera: Camera3D = $Camera3D

# Jumping
@export var jump_force: float = 5.0
var is_grounded: bool = false

# Stats
var health: int = 100
var max_health: int = 100
var game_manager: GameManager

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	camera.fov = fov
	game_manager = get_tree().root.get_child(0).get_node_or_null("GameManager")

func _input(event):
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotate_camera(event.relative)

func _process(_delta):
	if Input.is_action_just_pressed("ui_focus_next"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED else Input.MOUSE_MODE_CAPTURED

func _physics_process(delta):
	# Handle movement
	var input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var current_speed = sprint_speed if Input.is_action_pressed("ui_select") else speed
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	if direction:
		velocity.x = lerp(velocity.x, direction.x * current_speed, acceleration)
		velocity.z = lerp(velocity.z, direction.z * current_speed, acceleration)
	else:
		velocity.x = lerp(velocity.x, 0.0, air_resistance)
		velocity.z = lerp(velocity.z, 0.0, air_resistance)
	
	# Apply gravity
	if not is_on_floor():
		velocity.y -= 9.8 * delta
	else:
		if Input.is_action_just_pressed("ui_accept"):
			velocity.y = jump_force
	
	is_grounded = is_on_floor()
	move_and_slide()

func rotate_camera(mouse_delta: Vector2):
	rotate_y(-mouse_delta.x * mouse_sensitivity)
	camera.rotate_x(-mouse_delta.y * mouse_sensitivity)
	camera.rotation.x = clamp(camera.rotation.x, -PI/2, PI/2)

func take_damage(amount: int):
	health -= amount
	print("Player health: %d" % health)
	if game_manager:
		game_manager.take_damage(amount)
	if health <= 0:
		die()

func heal(amount: int):
	health = min(health + amount, max_health)
	print("Player healed. Health: %d" % health)

func die():
	print("Player died!")
	if game_manager:
		game_manager.game_over()
