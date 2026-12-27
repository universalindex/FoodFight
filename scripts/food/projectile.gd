class_name Projectile
extends RigidBody3D

var food: FoodData


func _ready() -> void:
	gravity_scale = food.gravity_scale
	freeze = true
	freeze_mode = RigidBody3D.FREEZE_MODE_KINEMATIC


func launch(direction: Vector3, shooter: Node3D) -> void:
	linear_velocity = direction * food.projectile_speed
	set_meta("shooter", shooter)


func _integrate_forces(state: PhysicsDirectBodyState3D) -> void:
	var from := state.transform.origin
	var to := from + linear_velocity * state.step
	var space: PhysicsDirectSpaceState3D = state.get_world_3d().direct_space_state
	var query := PhysicsRayQueryParameters3D.create(from, to)
	query.exclude = [get_parent()]
	if get_meta("shooter") != null:
		query.exclude.append(get_meta("shooter"))
	var hit: Dictionary = space.intersect_ray(query)
	if hit.is_empty():
		state.transform.origin = to
		return
	state.transform.origin = hit.position
	_on_impact(hit)


func _on_impact(hit: Dictionary) -> void:
	var collider: Node = hit.collider
	if food.splash_radius > 0.0:
		for body in get_tree().get_nodes_in_group("targets"):
			if body == collider or not (body is Area3D):
				continue
			if body.global_position.distance_to(global_position) <= food.splash_radius:
				body.take_hit(food)
	if collider.has_method("take_hit"):
		collider.take_hit(food)
	queue_free()