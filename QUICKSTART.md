# Quick Start Guide - Funny Horror Game

Get your game up and running in 5 minutes!

## 🚀 Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/TWagenvoort/Godot-Horror_Game.git
   cd Godot-Horror_Game
   ```

2. **Open in Godot 4.x**
   - Launch Godot
   - Click "Open Project"
   - Select the project folder
   - Click "Open"

3. **Create required scenes**
   - You need to create the scene files in Godot editor:
     - `scenes/main.tscn` - Main game scene
     - `scenes/player.tscn` - Player prefab
     - `scenes/enemy.tscn` - Enemy prefab

4. **Run the game**
   - Press F5 or click Play ▶️

## ⚙️ Initial Setup

### Step 1: Create Main Scene

1. In Godot, go to Scene → New Scene
2. Add a Node3D as root, name it "Main"
3. Attach the script `scenes/main.gd`
4. Add two child nodes (Node):
   - Name one "GameManager"
   - Name one "StoryManager"
5. Attach scripts:
   - GameManager → `scripts/game_manager.gd`
   - StoryManager → `scripts/story_manager.gd`
6. Save as `scenes/main.tscn`

### Step 2: Create Player Scene

1. New Scene: CharacterBody3D as root, name it "Player"
2. Add child nodes:
   - Camera3D (name: "Camera3D")
   - CollisionShape3D (CapsuleShape3D, adjust height to ~2m)
3. Attach script: `scripts/player.gd` to root
4. Configure exports in Inspector:
   - Speed: 5.0
   - Sprint Speed: 8.0
   - Mouse Sensitivity: 0.003
5. Save as `scenes/player.tscn`

### Step 3: Create Enemy Scene

1. New Scene: CharacterBody3D as root, name it "Enemy"
2. Add child nodes:
   - MeshInstance3D (add a BoxMesh for testing)
   - CollisionShape3D (BoxShape3D)
3. Attach script: `scripts/enemy.gd` to root
4. Configure exports:
   - Health: 30
   - Damage: 10
   - Chase Speed: 5.0
5. Save as `scenes/enemy.tscn`

### Step 4: Create World/Environment

1. In main.tscn, add a CSGBox3D for ground
2. Adjust size to something like (50, 1, 50)
3. Add some walls as additional CSGBox3D nodes
4. Make sure they have collision shapes
5. Add a DirectionalLight3D for lighting

## 🎮 First Test Run

1. Add Player instance to main scene
2. Press F5 to run
3. You should be able to:
   - Move with WASD
   - Look with mouse
   - Jump with Space
   - Sprint with Shift

## 🎨 Customize Your First Level

### Edit story.json

Open `data/story.json` and customize the first level:

```json
{
  "levels": [
    {
      "name": "My Awesome Level",
      "description": "My first level!",
      "enemies": [
        {
          "name": "Test Enemy",
          "position": [5, 1, 5],
          "health": 20,
          "damage": 5,
          "speed": 2,
          "patrol_points": [
            [5, 1, 5],
            [10, 1, 5],
            [10, 1, 10],
            [5, 1, 10]
          ]
        }
      ]
    }
  ]
}
```

### Run and Test

1. Press F5 to run
2. An enemy should spawn at (5, 1, 5)
3. Walk near it - it should patrol
4. Get close - it should chase you
5. Touch it - it should attack

## 📁 Folder Structure Check

Make sure you have:

```
Godot-Horror_Game/
├── project.godot
├── scenes/
│   ├── main.tscn
│   ├── main.gd
│   ├── player.tscn
│   └── enemy.tscn
├── scripts/
│   ├── game_manager.gd
│   ├── player.gd
│   ├── enemy.gd
│   └── story_manager.gd
└── data/
    ├── story.json
    └── settings.ini
```

## ✅ Next Steps

1. **Add more levels** - Edit `data/story.json`
2. **Customize models** - Add your 3D models to `user://models/`
3. **Add audio** - Place audio files in `user://audio/`
4. **Adjust gameplay** - Modify exports in scripts
5. **Read CUSTOMIZATION_GUIDE.md** - For advanced features

## 🔧 Troubleshooting

### "Scene not found" error
- Make sure all .tscn files are created and saved
- Check file paths in scripts match your scene names

### Player falls through world
- Make sure ground has a CollisionShape3D
- Check physics layers in project settings

### Enemies don't appear
- Check `scenes/enemy.tscn` exists
- Verify story.json syntax (JSON can be picky!)
- Look at Output tab for error messages

### Game runs but nothing happens
- Click Play (F5) to see game output
- Check for red error messages in Output tab
- Verify main.tscn is set as main scene

## 📞 Getting Help

- Check README.md for full documentation
- Read CUSTOMIZATION_GUIDE.md for detailed customization
- Look at [Godot Docs](https://docs.godotengine.org/)

---

**You're all set! Start making your hilarious horror game! 🎮👻**
