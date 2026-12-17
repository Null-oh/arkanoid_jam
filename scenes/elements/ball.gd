extends RigidBody2D

@export var speed : float = 300.0
var speed_mult : float = 1.5
@export var ramp : StaticBody2D
@onready var start : bool = false
@onready var ball_texture: TextureRect = $ball_texture

func _ready() -> void:
	if !ramp:
		print("NO RAMP 1")
	else:
		#await get_tree().create_timer(0.1).timeout
		self.global_position = ramp.launch_coords
	
	self.linear_damp = 0.0
	self.linear_damp_mode = RigidBody2D.DAMP_MODE_REPLACE
	linear_velocity = Vector2.ZERO
	
	Global.bonus_added.connect(apply_bonus)
	Global.bonus_ended.connect(reset_texture)
	
	if !ramp:
		print("NO RAMP 2")
	else:
		await get_tree().create_timer(0.2).timeout
		self.global_position = ramp.launch_coords

func apply_bonus(bonus_name : Global.bonus):
	print("ON BALL: ", bonus_name)
	match bonus_name:
		Global.bonus.BIG_BALL:
			ball_texture.texture = Global.ball_preloads["big"]
		Global.bonus.SMALL_BALL:
			ball_texture.texture = Global.ball_preloads["normal"]
		Global.bonus.FAST_BALL:
			if Global.active_bonuses.has(Global.bonus.SLOW_BALL):
				Global.active_bonuses.erase(Global.bonus.SLOW_BALL)
			linear_velocity *= speed_mult
		Global.bonus.SLOW_BALL:
			if Global.active_bonuses.has(Global.bonus.FAST_BALL):
				Global.active_bonuses.erase(Global.bonus.FAST_BALL)
			linear_velocity /= speed_mult
	
	print("BALL SPEED = ", linear_velocity)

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
