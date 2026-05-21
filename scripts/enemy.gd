extends CharacterBody3D
class_name Enemy

# AI States
enum AIState { IDLE, PATROL, CHASE, ATTACK }

# AI Properties
@export var ai_state: AIState = AIState.IDLE
@export var patrol_speed: float = 2.0
@export var chase_speed: float = 5.0
@export var attack_speed: float = 0.0
@export var detection_range: float = 15.0
@export var attack_range: float = 2.0

# Combat
@export var health: int = 30
@export var max_health: int = 30
@export var damage: int = 10
@export var attack_cooldown: float = 2.0
var attack_timer: float = 0.0

# Patrol
@export var patrol_points: Array[Vector3] = []
var current_patrol_index: int = 0

# References
var player: Node3D
var game_manager: GameManager
var animation_player: AnimationPlayer

func _ready():
	player = get_tree().root.get_child(0).find_child("Player", true, false)
	game_manager = get_tree().root.get_child(0).get_node_or_null("GameManager")
	animation_player = get_node_or_null("AnimationPlayer")
	
	if patrol_points.is_empty():
		patrol_points = [global_position]

func _physics_process(delta):
	update_ai_state()
	
	match ai_state:
		AIState.IDLE:
			handle_idle(delta)
		AIState.PATROL:
			handle_patrol(delta)
		AIState.CHASE:
			handle_chase(delta)
		AIState.ATTACK:
			handle_attack(delta)
	
	if not is_on_floor():
		velocity.y -= 9.8 * delta
	
	move_and_slide()

func update_ai_state():
	if not player:
		return
	
	var distance_to_player = global_position.distance_to(player.global_position)
	
	if distance_to_player < attack_range:
		ai_state = AIState.ATTACK
	elif distance_to_player < detection_range:
		ai_state = AIState.CHASE
	else:
		ai_state = AIState.PATROL

func handle_idle(_delta):
	velocity = Vector3.ZERO

func handle_patrol(delta):
	if patrol_points.is_empty():
		return
	
	var target = patrol_points[current_patrol_index]
	var direction = (target - global_position).normalized()
	
	if global_position.distance_to(target) < 1.0:
		current_patrol_index = (current_patrol_index + 1) % patrol_points.size()
	else:
		velocity.x = direction.x * patrol_speed
		velocity.z = direction.z * patrol_speed

func handle_chase(delta):
	if not player:
		return
	
	var direction = (player.global_position - global_position).normalized()
	velocity.x = direction.x * chase_speed
	velocity.z = direction.z * chase_speed
	
	# Look at player
	look_at(player.global_position + Vector3(0, 1, 0))

func handle_attack(delta):
	if not player:
		return
	
	# Face player
	look_at(player.global_position + Vector3(0, 1, 0))
	velocity = Vector3.ZERO
	
	# Handle attack cooldown
	attack_timer -= delta
	if attack_timer <= 0:
		perform_attack()
		attack_timer = attack_cooldown

func perform_attack():
	if player:
		player.take_damage(damage)
		print("%s attacks player!" % name)

func take_damage(amount: int):
	health -= amount
	print("%s health: %d" % [name, health])
	if health <= 0:
		die()

func die():
	print("%s died!" % name)
	if game_manager:
		game_manager.add_score(10)
	queue_free()
