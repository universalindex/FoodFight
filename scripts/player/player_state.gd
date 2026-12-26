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