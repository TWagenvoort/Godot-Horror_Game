# Customization Guide - Funny Horror Game

This guide will help you customize every aspect of the game to create your own unique funny horror experience!

## 📖 Table of Contents

1. [Story & Levels](#story--levels)
2. [Custom 3D Models](#custom-3d-models)
3. [Audio & Sound Effects](#audio--sound-effects)
4. [Enemy Customization](#enemy-customization)
5. [Player Settings](#player-settings)
6. [Advanced Customization](#advanced-customization)

---

## Story & Levels

### Editing story.json

The `data/story.json` file controls all your levels, enemies, and dialogue.

### Adding a New Level

```json
{
  "levels": [
    {
      "name": "My Custom Level",
      "description": "This is my awesome custom level!",
      "environment": "my_environment",
      "music": "level_music.ogg",
      "enemies": [],
      "objectives": []
    }
  ]
}
```

**Level Properties:**
- `name` (string): Display name of the level
- `description` (string): Level description shown to player
- `environment` (string): Environment theme
- `music` (string): Background music filename
- `enemies` (array): Array of enemy configurations
- `objectives` (array): Level objectives for the player

### Configuring Enemies in Levels

```json
{
  "enemies": [
    {
      "name": "Derpy Ghost",
      "type": "ghost",
      "position": [10, 1, 5],
      "health": 20,
      "damage": 5,
      "speed": 2.5,
      "patrol_points": [
        [10, 1, 5],
        [15, 1, 5],
        [15, 1, 10],
        [10, 1, 10]
      ]
    }
  ]
}
```

**Enemy Properties:**
- `name` (string): Enemy name
- `type` (string): Enemy type/archetype
- `position` (array [x, y, z]): Spawn position
- `health` (integer): Enemy HP
- `damage` (integer): Damage dealt per attack
- `speed` (float): Chase/patrol speed
- `patrol_points` (array of [x, y, z]): Points to patrol between

### Adding Dialogue

```json
{
  "dialogues": {
    "level_1_intro": "Welcome to the spooky mansion!",
    "enemy_encounter": "Oh no! A funny ghost!",
    "victory": "You made it out alive!"
  }
}
```

Access dialogue in code:
```gdscript
var dialogue = story_manager.get_dialogue("level_1_intro")
```

---

## Custom 3D Models

### Setting Up Model Folders

1. Open Godot file browser
2. Navigate to the project folder
3. Create a `user://models/` directory
4. Organize by type:
   ```
   user://models/
   ├── characters/
   ├── enemies/
   ├── environment/
   └── props/
   ```

### Supported Formats

- `.gltf` (recommended)
- `.glb`
- `.fbx`
- `.obj` (with `.mtl`)
- `.dae` (Collada)

### Exporting from Blender

1. **Object preparation:**
   - Apply all transforms (Ctrl+A → Apply All Transforms)
   - Join meshes if needed (Ctrl+J)
   - Apply modifiers

2. **Export as glTF:**
   - File → Export → glTF 2.0 (.glb/.gltf)
   - Check "Include Animations" if needed
   - Check "Include Armatures" for rigged models
   - Select "glTF Binary (.glb)" for single file

3. **Place in project:**
   - Copy to `user://models/enemies/my_enemy.glb`

### Using Custom Models in Code

```gdscript
# Load and instantiate a model
var model_scene = load("user://models/enemies/my_enemy.glb")
var instance = model_scene.instantiate()
add_child(instance)
```

### Replacing Enemy Models

1. Export your model as `.glb`
2. Place it in `user://models/enemies/`
3. Edit the enemy prefab or spawn script to load it

---

## Audio & Sound Effects

### Setting Up Audio Folders

```
user://audio/
├── music/
│   ├── level_1_theme.ogg
│   ├── boss_music.ogg
│   └── menu_theme.ogg
└── sfx/
    ├── footstep.ogg
    ├── attack_hit.ogg
    ├── ghost_laugh.ogg
    └── door_open.ogg
```

### Audio Format Recommendations

- **Music**: `.ogg` (Vorbis)
- **SFX**: `.ogg` or `.wav` (both work well)
- **Bitrate**: 128-192 kbps for music, 64-128 kbps for SFX
- **Sample Rate**: 44100 Hz or 48000 Hz

### Converting Audio Files

Using FFmpeg:
```bash
# Convert MP3 to OGG
ffmpeg -i input.mp3 -c:a libvorbis -q:a 6 output.ogg

# Convert WAV to OGG
ffmpeg -i input.wav -c:a libvorbis -q:a 6 output.ogg
```

### Playing Audio in Code

```gdscript
# Play music
var audio_stream_player = AudioStreamPlayer.new()
add_child(audio_stream_player)
audio_stream_player.stream = load("user://audio/music/level_1.ogg")
audio_stream_player.play()

# Play SFX
var sfx_player = AudioStreamPlayer3D.new()
add_child(sfx_player)
sfx_player.stream = load("user://audio/sfx/ghost_laugh.ogg")
sfx_player.global_position = enemy.global_position
sfx_player.play()
```

### Updating Level Music

In `story.json`:
```json
{
  "levels": [
    {
      "music": "my_custom_music.ogg"
    }
  ]
}
```

---

## Enemy Customization

### Adjusting Enemy AI

Edit `scripts/enemy.gd` exports:

```gdscript
@export var patrol_speed: float = 2.0          # Speed during patrol
@export var chase_speed: float = 5.0           # Speed when chasing
@export var detection_range: float = 15.0      # Distance to detect player
@export var attack_range: float = 2.0          # Distance to start attacking
@export var damage: int = 10                   # Damage per hit
@export var attack_cooldown: float = 2.0       # Seconds between attacks
```

### Creating Different Difficulty Enemies

```json
{
  "enemies": [
    {
      "name": "Weak Ghost",
      "type": "ghost",
      "position": [0, 1, 0],
      "health": 15,
      "damage": 3,
      "speed": 2.0
    },
    {
      "name": "Strong Ghost",
      "type": "ghost",
      "position": [20, 1, 0],
      "health": 50,
      "damage": 15,
      "speed": 6.0
    }
  ]
}
```

### Custom Enemy Behaviors

Create new enemy type by extending `Enemy`:

```gdscript
# scripts/flying_enemy.gd
extends Enemy

@export var hover_height: float = 3.0
@export var bob_speed: float = 2.0
var bob_time: float = 0.0

func _physics_process(delta):
	bob_time += delta
	var target_y = hover_height + sin(bob_time * bob_speed) * 0.5
	global_position.y = lerp(global_position.y, target_y, 0.1)
	
	super(delta)
```

---

## Player Settings

### Adjusting Player Movement

Edit `scripts/player.gd` exports:

```gdscript
@export var speed: float = 5.0              # Normal walking speed
@export var sprint_speed: float = 8.0       # Sprint speed
@export var mouse_sensitivity: float = 0.003 # Mouse look speed
@export var fov: float = 75.0               # Field of view
@export var jump_force: float = 5.0         # Jump height
```

### Easy Settings File Configuration

Edit `data/settings.ini`:

```ini
[gameplay]
player_speed=5.0
player_sprint_speed=8.0
mouse_sensitivity=0.003
fov=75
jump_force=5.0
```

Load in code:
```gdscript
var config = ConfigFile.new()
config.load("user://settings.ini")
var speed = config.get_value("gameplay", "player_speed", 5.0)
```

---

## Advanced Customization

### Adding New Mechanics

#### 1. Item Pickup System

```gdscript
# scripts/item.gd
extends Area3D

var item_type: String = "health"
var item_value: int = 25

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body is Player:
		if item_type == "health":
			body.heal(item_value)
		queue_free()
```

#### 2. Door/Gate System

```gdscript
# scripts/door.gd
extends Node3D

@export var is_open: bool = false
@export var open_speed: float = 2.0
var target_rotation: float = 0

func _process(delta):
	rotation.y = lerp(rotation.y, target_rotation, open_speed * delta)

func toggle_door():
	is_open = !is_open
	target_rotation = PI / 2 if is_open else 0
```

#### 3. Custom Difficulty Settings

Add to `game_manager.gd`:

```gdscript
enum Difficulty { EASY, NORMAL, HARD, NIGHTMARE }
var current_difficulty: Difficulty = Difficulty.NORMAL

func apply_difficulty():
	match current_difficulty:
		Difficulty.EASY:
			enemy_damage = 5
			max_health = 150
		Difficulty.HARD:
			enemy_damage = 20
			max_health = 75
		Difficulty.NIGHTMARE:
			enemy_damage = 30
			max_health = 50
```

### Modifying Game Flow

#### Custom Level Sequence

Edit in `story_manager.gd`:

```gdscript
func get_next_level():
	var next_level = current_level + 1
	if next_level >= story_data["levels"].size():
		# Game complete!
		if game_manager:
			game_manager.game_complete()
		return
	
	load_level(next_level)
```

#### Time-Based Events

```gdscript
var level_time: float = 0.0
var time_limit: float = 300.0  # 5 minutes

func _process(delta):
	level_time += delta
	
	if level_time >= time_limit:
		game_manager.game_over()

	if level_time == 60:  # After 1 minute
		spawn_extra_enemies()
```

### Performance Optimization

#### LOD System

```gdscript
func _process(_delta):
	var player_pos = player.global_position
	
	for enemy in enemies:
		var distance = enemy.global_position.distance_to(player_pos)
		
		if distance > 30:
			enemy.visible = false
		else:
			enemy.visible = true
```

#### Object Pooling

```gdscript
var enemy_pool: Array[Enemy] = []
var pool_size: int = 10

func _ready():
	for i in pool_size:
		var enemy = enemy_scene.instantiate()
		enemy.visible = false
		add_child(enemy)
		enemy_pool.append(enemy)

func get_pooled_enemy():
	for enemy in enemy_pool:
		if not enemy.visible:
			enemy.visible = true
			return enemy
	return null
```

---

## 🎨 Asset Organization Tips

1. **Name consistently**: `enemy_ghost_01.glb`, `music_level_1.ogg`
2. **Organize in folders**: Keep assets separated by type
3. **Document custom changes**: Keep a list of modifications
4. **Version your story**: Back up `story.json` before major edits
5. **Test frequently**: Play your levels after making changes

## 🐛 Debugging Tips

1. **Enable debug printing**:
   ```gdscript
   print("Debug: " + var_name)
   ```

2. **Check scene tree**: Scene → Tree → enable Remote Tree
3. **Use debugger**: Debug → Open GDScript Debugger
4. **Profile performance**: Debug → Monitor

## 📚 Additional Resources

- [Godot 3D Docs](https://docs.godotengine.org/en/stable/community/)
- [Blender Export Guide](https://www.blender.org/)
- [Audio Conversion Tools](https://www.ffmpeg.org/)
- [Free Asset Sites](https://sketchfab.com/)

---

**Happy Customizing! Create your masterpiece! 🎮✨**
