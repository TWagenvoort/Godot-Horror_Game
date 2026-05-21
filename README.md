# Funny Horror Game - Godot Edition

A first-person 3D funny horror game framework built in Godot 4.x. Perfect for creating hilarious horror experiences with fully customizable storylines, enemies, and assets.

## 🎮 Features

- **First-Person Player Controller**: Smooth mouse look and WASD movement
- **Enemy AI System**: Patrol, chase, and attack states with full customization
- **Story Manager**: JSON-based narrative system for easy level creation
- **Game Manager**: Complete game flow control (menus, pause, game over states)
- **Fully Customizable**: Change story, add custom 3D models, audio, and textures
- **Performance Optimized**: Built with Godot 4.x best practices

## 📋 Requirements

- Godot 4.0 or later
- Basic understanding of Godot editor
- 3D models (you can create your own or find free ones)
- Audio files (optional)

## 🚀 Getting Started

1. **Clone this repository**
   ```bash
   git clone https://github.com/TWagenvoort/Godot-Horror_Game.git
   cd Godot-Horror_Game
   ```

2. **Open in Godot**
   - Launch Godot 4.x
   - Click "Open Project"
   - Select the project folder

3. **Run the game**
   - Press F5 or click the Play button
   - Use WASD to move, mouse to look around
   - Space to jump, Shift to sprint

## 📁 Project Structure

```
├── scenes/
│   ├── main.tscn        # Main game scene
│   ├── main.gd          # Scene initialization script
│   ├── player.tscn      # Player prefab
│   └── enemy.tscn       # Enemy prefab
├── scripts/
│   ├── game_manager.gd  # Game state and flow control
│   ├── player.gd        # First-person controller
│   ├── enemy.gd         # Enemy AI behavior
│   └── story_manager.gd # Story and level loading
├── data/
│   ├── story.json       # Levels, enemies, dialogue configuration
│   └── settings.ini     # Gameplay settings
├── README.md            # This file
└── CUSTOMIZATION_GUIDE.md # Detailed modding guide
```

## 🎨 Customization

### Change the Story

Edit `data/story.json` to:
- Add new levels
- Configure enemies (position, health, damage, speed)
- Add dialogue
- Set patrol paths

Example:
```json
{
  "levels": [
    {
      "name": "Your Level",
      "description": "Level description",
      "enemies": [
        {
          "name": "Enemy Name",
          "position": [0, 1, 0],
          "health": 30,
          "damage": 10,
          "speed": 3
        }
      ]
    }
  ]
}
```

### Add Custom 3D Models

1. Create a folder: `user://models/`
2. Export your 3D models as `.gltf` or `.fbx`
3. Place them in the models folder
4. Reference them in scripts:
   ```gdscript
   var model = load("user://models/my_enemy.gltf")
   ```

### Add Custom Audio

1. Create folders:
   - `user://audio/music/`
   - `user://audio/sfx/`
2. Place audio files (`.ogg` format recommended)
3. Load in code:
   ```gdscript
   var sound = AudioStream.load("user://audio/sfx/hit.ogg")
   ```

### Adjust Gameplay Settings

Edit `data/settings.ini` to tweak:
- Player speed and jump force
- Enemy AI parameters
- Camera sensitivity
- Graphics and audio settings

## 🎮 Controls

| Key | Action |
|-----|--------|
| WASD | Move |
| Mouse | Look around |
| Space | Jump |
| Shift | Sprint |
| ESC | Capture/Release mouse |
| P | Pause game |

## 📚 System Overview

### Player Controller (`scripts/player.gd`)
- Smooth first-person movement
- Configurable speed and acceleration
- Mouse look with camera rotation clamps
- Jump and sprint mechanics
- Health system

### Enemy AI (`scripts/enemy.gd`)
- 4 AI states: IDLE, PATROL, CHASE, ATTACK
- Automatic state transitions based on player distance
- Patrol point system
- Configurable health, damage, and speed
- Attack cooldown system

### Story Manager (`scripts/story_manager.gd`)
- Loads levels from JSON
- Spawns enemies with custom configurations
- Manages dialogue
- Handles level progression

### Game Manager (`scripts/game_manager.gd`)
- Game state management
- Score and health tracking
- Pause functionality
- Game over and level complete states

## 🔧 Extending the Game

### Add New Enemy Types

1. Create a new script inheriting from `Enemy`
2. Override `handle_attack()` or AI methods
3. Instantiate in `story_manager.gd`

### Add Interactive Objects

1. Create a new scene with an Area3D
2. Add a script with interaction logic
3. Add to levels in `story.json`

### Add Inventory System

1. Create `scripts/inventory.gd`
2. Add item pickup logic
3. Integrate with UI manager

## 🐛 Troubleshooting

**Player falls through world:**
- Ensure ground has a CollisionShape3D
- Check physics layers are configured

**Enemies not spawning:**
- Verify `enemy.tscn` exists
- Check story.json syntax
- Look at console for error messages

**Performance issues:**
- Reduce enemy_count_multiplier in settings.ini
- Lower graphics quality settings
- Use LOD (Level of Detail) for 3D models

## 📝 License

This project is open source. Feel free to use it for your own projects!

## 🤝 Contributing

Contributions are welcome! Feel free to:
- Report bugs
- Suggest features
- Submit pull requests
- Share custom content

## 🎓 Learning Resources

- [Godot Documentation](https://docs.godotengine.org/)
- [Godot 3D Tutorial](https://docs.godotengine.org/en/stable/getting_started/introduction/first_3d_game/index.html)
- [GDScript Reference](https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/index.html)

---

**Happy game developing! Make something hilarious! 👻😂**
