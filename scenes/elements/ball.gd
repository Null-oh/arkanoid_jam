extends RigidBody2D

@export var speed : float = 300.0
@export var ramp : StaticBody2D
@onready var start : bool = false
@onready var ball_texture: TextureRect = $ball_texture

func _ready() -> void:
	if !ramp:
		print("NO RAMP")
	else:
		await get_tree().create_timer(0.1).timeout
		self.global_position = ramp.launch_coords
	
	self.linear_damp = 0.0
	self.linear_damp_mode = RigidBody2D.DAMP_MODE_REPLACE
	linear_velocity = Vector2.ZERO
	
	Global.bonus_added.connect(set_texture)
	Global.bonus_ended.connect(reset_texture)

func set_texture(bonus_name : Global.bonus):
	match bonus_name:
		Global.bonus.BIG_BALL:
			ball_texture.texture = Global.ball_preloads["big"]

func reset_texture(bonus_name : Global.bonus):
	match bonus_name:
		Global.bonus.BIG_BALL:
			ball_texture.texture = Global.ball_preloads["normal"]

func _integrate_forces(state):
	if start:
		if !ramp.launch_coords.is_finite():
			print("RAMP ERROR")
			return
		state.transform.origin = ramp.launch_coords
		state.linear_velocity = Vector2.ZERO

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if start:
			if not ramp.launch_coords.is_finite():
				push_error("launch_coords BAD: %s" % ramp.launch_coords)
				start = false
				return
			linear_velocity = Vector2(-200, -200).normalized() * speed
			start = false
