# Food Fight FPS: Design Document

Draft 1 · December 26, 2026 · Owner: Noah

Labels: **Decided** is Noah’s call. **Proposed** is a suggestion he can change. **Open** needs his answer before it is built.

## Working agreement for the building agent

- **Decided:** Noah has never built a game. His goals are to learn by building and to end with a good, finished public release.
- **Decided:** He will write very little code. Teach concepts using this project, point things out, and give him small writing exercises after an example and explanation.
- **Decided:** Walk through code changes with explanations. While debugging, answer questions and point him in the right direction before solving it outright.
- **Decided:** Code meant to be inserted must exactly match what is needed. Illustrative code must be clearly wrong and for something else. Always mention required imports.
- **Proposed:** Do the bulk of the implementation in small, playable steps.

## The game

- **Decided:** A team-vs-team first-person food fight with several game modes, similar in spirit to Overwatch. It is not about territory.
- **Decided:** Splatoon-level graphics, for Windows and Linux.
- **Proposed:** Use these games as quality and feel references only, with original art, characters and names.

**Match setup (Decided):** 5 vs 5, with bots filling empty slots. The first game mode is a capture point: a team stands on the point to fill its progress bar, taking about 30 seconds, and the point swaps between two locations. No flag is carried.

**Capture point rules (Decided):**

- A team with more players on the point keeps filling its bar. With equal numbers, progress pauses.
- A team pushed off the point loses its progress slowly.
- The first team to 3 captures wins.

**Proposed:** 30 seconds of filling captures the point, each team has its own bar, progress drains at one third of the fill speed, and the point moves to the other spot after each capture.

## Core combat

Make targets wet with sauces, then punish them with solids. Rinsing heals but leaves you vulnerable.

| Family | Behavior (Decided) |
| --- | --- |
| Sauces | Low damage, add wetness |
| Solids | Big damage against wet targets and special side effects. On dry targets the effect depends on the food |
| Semi-solids | Damage regardless of wetness, no special side effects |

Families may overlap. The semi-solid row is an interpretation of Noah’s notes and should be confirmed.

**Delivery (Decided):** stream weapons (sauce dispensers, spray cans, perhaps a mashed potato launcher) and thrown items (including sauce packets) that deal direct damage. Some foods splash. Liquids have a flow rate: higher flow fires faster but also washes solid items off the target.

**Combos (Decided):** team combos only, such as mashed potatoes followed by gravy. Loadout design prevents solo combos, so the code does not track who landed each food. **Proposed:** put both halves of a combo in the same loadout slot, so one player cannot normally carry both.

## Food roster

The roster is **Decided**. Numbers and food families are **Open**, to be proposed and playtested.

**Mains**

- Ketchup and mustard (also available as a side): ketchup deals lots of splat, mustard lots of stain
- Potatoes
- Gravy
- Grape juice: comparatively high stain damage, low damage multiplier
- Lemon juice
- Apples
- Popsicle: a little splat at first, then stain slowly over time
- Banana
- Ice cream: slight slowing effect

**Sides**

- Corn: low damage over an area
- Salad: lots of damage at very short range
- Nuggets: combo with everything, but weakly
- Spray bottle: heals others but makes them wet
- Corn syrup: heals but inflicts permanent wetness

**Specials**

- Sauce packets: thrown, as a splatter or a bomb or mine
- Pickles: thrown like tiny curving frisbees
- Licorice: a rope that pulls the target closer
- Pam: no damage, gives a light shield to whoever is sprayed. For a few seconds, solids slide off instead of sticking
- Flour or powdered sugar: blinds an area
- Frosting: slows, with no damage

## Health, rinsing and respawn

- **Decided:** A quick rinse removes stuck food, which is the healing, and makes the player wet.
- **Decided:** Some damage cannot be rinsed away. It shows as stains, not physical food.
- **Decided:** Respawn gives a fresh, clean character after a timeout. It should be very inconvenient without changing the whole match or causing rage.
- **Proposed:** Penalize death with the timer and a farther spawn point. Skip debuffs at first, since they can make a losing player keep losing.
- **Open:** How long does wetness last?

**Respawn time:** **Proposed:** start at 8 seconds, kept as one easily changed setting.

**Rinse locations (Decided):** build both map stations and rinse-anywhere, then playtest. **Proposed:** make each one a setting that can be switched off.

**Damage and health bar (Decided):** **splat** is washable damage and **stain** is permanent until respawn. Both show on one health bar, with stain greyed out as health you cannot get back. A player dies when splat plus stain reaches maximum health. About 5% of all splat damage becomes stain automatically, and some foods add more. Damage multipliers start tiny.

## Characters and loadouts

- **Decided:** Each player picks a loadout from a few options, such as main, side and special.
- **Decided:** Everyone wears white clothes, and damage is visible on them.
- **Decided, far later:** Skin tone, gender and clothing style options.
- **Proposed:** Show team identity with a brightly colored accessory that stains do not cover.

## Technical approach

- **Proposed:** Godot with GDScript. It is free and runs on Windows and Linux.
- **Proposed:** Define each food as a data resource (family, delivery, splat damage, stain damage, wetness, flow rate, splash radius, side effect) so new foods need little new code.
- **Proposed:** Track health, wetness and stuck food as game state. Visuals only display that state.
- **Proposed:** Draw splat marks and stain marks from separate lists per character. A rinse clears only the splat marks. Respawn clears both.
- **Proposed:** Build against bots first, then add online play before release. Keep player input separate from game rules from the start, and let a server or host decide hits and health.

## Build order

Each step is **Proposed** and ends with something playable.

| Step | Build | Done when |
| --- | --- | --- |
| 1 | Movement and camera in a plain room | Walking, looking and jumping feel good |
| 2 | One thrown food and a target | Throws arc and register hits |
| 3 | Health, one sauce, one solid, wetness | The sauce-then-solid combo works |
| 4 | Rinsing, stains, respawn | The clothes show what happened |
| 5 | Simple bots and the capture point mode | A full match can be won or lost |
| 6 | Art, splats, sound | One map looks and sounds finished |
| 7 | Online multiplayer | Two computers can finish a match |
| 8 | More foods, maps, modes, balance | Outside players enjoy it |
| 9 | Release | Windows and Linux builds are published |

**Proposed:** Test a tiny two-computer connection after step 3, to catch networking design problems early.

## Open questions

- What are each food’s family, numbers and remaining side effects?
- Where will it be released, and will it be free or paid?

## Technical specification

Everything here is **Proposed**. The code is a starting point that has not been run, so test it before building on it. All numbers are first guesses for playtesting.

### Rules for the building agent

- Use Godot 4.8 stable (standard build, GDScript). Do not use 4.9 development builds.
- Use Godot 4 syntax only: `CharacterBody3D`, `@export`, `await`. Not `KinematicBody`, `export var` or `yield`. Check the 4.8 documentation when unsure.
- Do one small task at a time. Run the game after each, and commit to Git when it works.
- Do not start the next build step until the current one meets its “Done when” line.
- Put tunable numbers in resources or constants, never scattered through logic.

### Project layout

```
res://
  data/foods/      one .tres file per food
  scripts/food/    food_data.gd, projectile.gd
  scripts/player/  player.gd, player_state.gd, loadout.gd
  scripts/bots/    bot.gd
  scripts/game/    match.gd, spawner.gd
  scenes/          player, projectile, maps, ui
  shaders/         character_splat.gdshader
```

Renderer: Forward+. Input actions: `move_forward`, `move_back`, `move_left`, `move_right`, `jump`, `fire`, `slot_main`, `slot_side`, `slot_special`, `rinse`.

### Player scene

```
Player (CharacterBody3D)
  CollisionShape3D
  Head (Node3D)
    Camera3D
  PlayerState (Node)
  Loadout (Node)
  Model (Node3D)
```

Mouse left and right turns `Player`. Up and down turns `Head`, clamped to about 89 degrees. Move in `_physics_process` with `move_and_slide()`.

### Food data

`scripts/food/food_data.gd`:

```gdscript
class_name FoodData
extends Resource

enum Family { SAUCE, SOLID, SEMI_SOLID }
enum Delivery { STREAM, THROWN }

@export var id: StringName
@export var display_name: String
@export var family: Family
@export var delivery: Delivery
@export var splat_damage: float = 0.0
@export var stain_damage: float = 0.0
@export var wet_multiplier: float = 1.0
@export var wetness_added: float = 0.0
@export var shots_per_second: float = 1.0
@export var projectile_speed: float = 18.0
@export var gravity_scale: float = 1.0
@export var splash_radius: float = 0.0
@export var washes_solids: bool = false
@export var side_effect: StringName
@export var combo_with: Array[StringName] = []
@export var splat_color: Color = Color.WHITE
@export var magazine_size: int = 10
@export var reload_seconds: float = 1.5
```

### Player state and damage

`scripts/player/player_state.gd`:

```gdscript
class_name PlayerState
extends Node

signal changed
signal died

const MAX_HEALTH := 100.0
const WET_THRESHOLD := 30.0
const WET_DECAY_PER_SECOND := 10.0
const COMBO_MULTIPLIER := 1.05
const AUTO_STAIN_SHARE := 0.05

var splat := 0.0
var stain := 0.0
var wetness := 0.0
var stuck: Array[StringName] = []
var is_dead := false


func _physics_process(delta: float) -> void:
	wetness = maxf(wetness - WET_DECAY_PER_SECOND * delta, 0.0)


func health() -> float:
	return MAX_HEALTH - splat - stain


func is_wet() -> bool:
	return wetness >= WET_THRESHOLD


func apply_hit(food: FoodData) -> void:
	if is_dead:
		return
	var multiplier := 1.0
	if is_wet():
		multiplier = food.wet_multiplier
	for other in food.combo_with:
		if stuck.has(other):
			multiplier *= COMBO_MULTIPLIER
			break
	if food.washes_solids:
		stuck.clear()
	var splat_hit := food.splat_damage * multiplier
	var auto_stain := splat_hit * AUTO_STAIN_SHARE
	splat += splat_hit - auto_stain
	stain += auto_stain + food.stain_damage * multiplier
	wetness = minf(wetness + food.wetness_added, 100.0)
	if food.family != FoodData.Family.SAUCE and not stuck.has(food.id):
		stuck.append(food.id)
	if health() <= 0.0:
		is_dead = true
		died.emit()
	changed.emit()


func rinse() -> void:
	if is_dead:
		return
	splat = 0.0
	stuck.clear()
	wetness = 100.0
	changed.emit()


func reset() -> void:
	splat = 0.0
	stain = 0.0
	wetness = 0.0
	stuck.clear()
	is_dead = false
	changed.emit()
```

Behavior to note: wetness is checked before the hit adds any, so a sauce never boosts itself. Washing removes stuck items and their side effects but restores no health. Side effects still need their own code, driven by `side_effect`.

Checks: take a food with 30 splat damage, no extra stain and a 1.1 wet multiplier. A dry player drops to 70 health and a wet one to 67. Rinsing the dry player brings them back to 98.5.

Health bar: one bar showing remaining health, then splat in a color (a rinse returns it), then stain in grey at the far end.

`FoodData` above covers basic hits only. Damage over time (popsicle), slows, blinding, pulling, mines, damage boosts and heals need their own fields and code. Spray bottle and corn syrup target teammates, so give them a separate heal method instead of `apply_hit()`.

**Reloading (Decided):** weapons reload like a normal shooter. Add a `reload` input action, and track the current ammo per equipped weapon, not in the shared `FoodData` resource.

### Weapons and hits

- One projectile scene serves every food. Each physics tick, apply gravity, then raycast from the old position to the new one so fast food cannot pass through walls or players.
- Stream weapons fire many small projectiles at `shots_per_second`. Do not simulate fluid.
- On impact, call `apply_hit()` on the target. For splash, apply it once to each player in range with a clear line of sight.
- Ignore the shooter, and leave friendly fire off.

### Splats and stains on characters

- Keep two fixed lists per character, splat marks and stain marks, of up to 32 each (position, radius, color). Replace the oldest when full.
- A spatial shader draws them over the white clothes, with noise on the edges. A rinse empties the splat list; respawn empties both.
- Prototype on an unmoving capsule, storing mark positions in the capsule’s local space.
- Animated characters need more care, or marks will slide as limbs move. Bake each vertex’s rest-pose position into a custom vertex channel, give each major bone its own hitbox, and convert every hit into rest-pose space before storing it.
- Use `Decal` nodes for marks on walls and floors, with a cap and oldest-first removal.

### Bots

Use `NavigationRegion3D` on the map and `NavigationAgent3D` on each bot. States: find target, approach, attack, retreat to rinse. Add a reaction delay and aim error. Bots use the same `PlayerState` and weapons as people.

### Online play

- Use Godot’s high-level multiplayer with `ENetMultiplayerPeer`.
- The server owns projectiles, hits, health and respawns. Clients send input and requests, and the server validates them.
- Use `MultiplayerSpawner` and `MultiplayerSynchronizer` for replication.
- Offline matches run the same server-side code path.
- Add movement prediction only after basic play works. Internet play also needs a plan for hosting and connecting through home routers.

### Performance target

60 frames per second on a mid-range PC. Test on both Windows and Linux at the end of every build step.
