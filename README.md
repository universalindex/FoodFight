# Food Fight FPS

A team-vs-team first-person food fight, in the spirit of Overwatch. Sauce your enemies to make them wet, then punish them with solids. Rinse to heal — but you'll be vulnerable while wet. 5v5 with bots filling empty slots; the first game mode is a capture point (first team to 3 captures wins).

Built with **Godot 4.8** (GDScript), targeting Windows and Linux at 60 FPS on mid-range hardware. Art is placeholder for now.

## Running it

1. Install [Godot 4.8 stable](https://godotengine.org/download) (standard build, not the .NET one).
2. Open the project folder in Godot and press **F5** (or run `scenes/maps/test_room.tscn`).

Controls: WASD move · Space jump · Mouse look · E rinse · R reload · 1/2/3 loadout slots · Left click fire.

## Project layout

```
data/foods/      one .tres file per food (all tunable numbers live here)
scripts/food/    food_data.gd, projectile.gd
scripts/player/  player.gd, player_state.gd, target_dummy.gd
scripts/bots/    bot.gd
scripts/game/    match.gd, spawner.gd
scenes/          player, maps, ui
shaders/         character splat/stain shader
docs/            living documentation and explainers (start with docs/README.md)
```

## Documentation

The [design document](Food%20Fight%20FPS%20Design%20Document.md) holds the rules and decisions. The [docs folder](docs/) is kept up to date as the game grows — it explains how systems work, with worked examples from actual gameplay code.

As an additional note this project was built a lot with AI, I did not know game development and wanted to learn it, the [docs folder](docs/) contains the learning exercises and explanations that helped me learn as I built the game.