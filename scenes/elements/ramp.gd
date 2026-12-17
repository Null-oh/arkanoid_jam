extends StaticBody2D

@onready var launch: Marker2D = $launch
var launch_coords : Vector2
@onready var start : bool = false
@onready var actual_texture: TextureRect = $actual_texture
@onready var shape: CollisionPolygon2D = $shape

func _ready() -> void:
	Global.bonus_added.connect(apply_bonus)
	shape.scale.x = 1.0
	actual_texture.texture = Global.ramp_preloads["normal"]

func _process(_delta: float) -> void:
	launch_coords = launch.global_position

func _unhandled_input(event: InputEvent) -> void:
	if start:
		if event is InputEventMouseMotion:
			self.global_position.x = event.position.x 
			#- 0.5 * get_viewport().get_visible_rect().size.x

func apply_bonus(bonus_name : Global.bonus):
	match bonus_name:
		Global.bonus.BIG_RAMP:
			actual_texture.texture = Global.ramp_preloads["big"]
			shape.scale.x = 1.3
		Global.bonus.SMALL_RAMP:
			if Global.active_bonuses.has(Global.bonus.BIG_RAMP):
				Global.active_bonuses.erase(Global.bonus.BIG_RAMP)
				shape.scale.x = 1.0
				actual_texture.texture = Global.ramp_preloads["normal"]
			else:
				actual_texture.texture = Global.ramp_preloads["small"]
				shape.scale.x = 0.7
		Global.bonus.LIFE:
			Global.extra_lives += 1
