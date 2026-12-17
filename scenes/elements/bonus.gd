extends RigidBody2D

var type : Global.bonus
@onready var skin: TextureRect = $skin

var timer : float = 0.0

func _ready() -> void:
	print("BONUS READY: ", type)
	match type: #skin
		Global.bonus.BIG_BALL: 
			skin.texture = Global.bonuses_preloads["big_ball"]
		Global.bonus.SMALL_BALL: 
			skin.texture = Global.bonuses_preloads["small_ball"]
		Global.bonus.SMALL_RAMP:
			skin.texture = Global.bonuses_preloads["small_ramp"]
		Global.bonus.BIG_RAMP:
			skin.texture = Global.bonuses_preloads["big_ramp"]
		Global.bonus.FAST_BALL:
			skin.texture = Global.bonuses_preloads["fast_ball"]
		Global.bonus.SLOW_BALL:
			skin.texture = Global.bonuses_preloads["slow_ball"]
		Global.bonus.LIFE:
			skin.texture = Global.bonuses_preloads["life"]
		Global.bonus.DED:
			skin.texture = Global.bonuses_preloads["death"]

func _on_pickup_body_entered(body: Node2D) -> void:
	if body.name == "Ramp":
		if !Global.active_bonuses.has(type):
			Global.active_bonuses.append(type)
		
		Global.bonus_added.emit(type)
		self.queue_free()
