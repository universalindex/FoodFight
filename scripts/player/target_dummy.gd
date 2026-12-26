extends Area3D

@export var health_label_path: NodePath

var state: PlayerState


func _ready() -> void:
	state = PlayerState.new()
	add_child(state)
	if not health_label_path.is_empty():
		var label := get_node_or_null(health_label_path) as Label
		if label:
			state.changed.connect(func() -> void: label.text = "HP %d" % int(state.health()))


func _on_input_event(_camera: Node, event: InputEvent, _position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and state != null:
		var food := load("res://data/foods/apple.tres") as FoodData
		state.apply_hit(food)