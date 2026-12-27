extends Area3D

var state: PlayerState


func _ready() -> void:
	add_to_group("targets")
	state = PlayerState.new()
	add_child(state)
	state.died.connect(_on_died)


func take_hit(food: FoodData) -> void:
	if state == null or state.is_dead:
		return
	print("%s hit for %.1f splat (hp %d, wet %s)" % [food.display_name, food.splat_damage, int(state.health()), state.is_wet()])
	state.apply_hit(food)


func _on_died() -> void:
	print("Target died. Respawning in 3s.")
	await get_tree().create_timer(3.0).timeout
	state.reset()