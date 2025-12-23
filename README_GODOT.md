# Godot Port (Godot 4.5)

This folder contains a minimal Godot 4.5 project scaffold to begin porting the `funcalendergame` Python CLI into a playable Godot prototype.

Quick start

1. Install Godot 4.5 (from https://godotengine.org). Prefer the standard editor build for your OS.
2. Open the `godot` folder as a project in Godot.
3. Run the `res://scenes/Main.tscn` scene.

Notes

- The project includes an Autoload singleton `GameState.gd` (registered in `project.godot`).
- Core logic files are in `scripts/` and initial scenes are in `scenes/`.
- This is an initial scaffold — UI and polish will be iterated after core logic is validated.

If you want, I can add a simple export pipeline or GitHub Actions to test headless runs.
