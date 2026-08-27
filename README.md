# Topdown Yard Mans

A top-down 2D survival game built with Godot 4.5. Defend your yard from waves of slimes, take shelter inside your home, and survive as many days as possible.

## Gameplay

- Slimes spawn in the yard and hunt the player
- The player can retreat into the house to avoid enemies
- A day/night cycle tracks your survival progress
- Health regenerates passively over time; stamina is spent while running

## Controls

| Key | Action |
|-----|--------|
| WASD | Move |
| Space | Attack |
| Shift | Run (costs stamina) |
| F | Enter / Exit home |
| L | Toggle lantern |
| ESC | Pause / Return to menu |
| Alt+Enter | Toggle fullscreen |
| 5 | Show debug values |

## Features

- Player health and stamina bars with passive regeneration
- Critical hit system (25% chance, 2× damage)
- Enemy HP bars that appear on damage
- White flash shader on enemy hit
- Camera zoom (mouse wheel) and screen shake on impact
- Day counter with real-time clock UI
- Pause menu with resume / main menu / quit options

## Tech Stack

- **Engine:** Godot 4.5 (Forward Plus renderer)
- **Language:** GDScript
- **Addon:** [Animated Sprite to Player (AS2P)](https://github.com/poohcom1/animated-sprite-to-player)

## Getting Started

1. Install [Godot 4.5](https://godotengine.org/download/)
2. Clone the repository:
   ```
   git clone https://github.com/agrebnevru/godot-topdown-yard-mans.git
   ```
3. Open Godot, click **Import**, and select the `project.godot` file
4. Press **F5** to run

## Project Structure

```
topdown-yard-mans/
├── assets/
│   ├── tiles/          # Tileset graphics (yard, home interior)
│   └── units/          # Player and enemy sprites
├── scenes/             # .tscn scene files
├── scripts/            # GDScript source files
├── shaders/            # Custom GLSL shaders
├── addons/AS2P/        # Animated Sprite to Player plugin
└── project.godot       # Godot project configuration
```

## License

This project is open source. Assets used are free for personal and commercial use — see individual asset credits in the `assets/` directory.
