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