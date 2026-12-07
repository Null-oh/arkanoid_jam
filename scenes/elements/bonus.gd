extends RigidBody2D

var type : Global.bonus

#temporary
@onready var skin: ColorRect = $skin
var timer : float = 0.0

func _ready() -> void:
	print("BONUS READY: ", type)
	match type: #skin
		Global.bonus.BIG_BALL: 
			skin.color = Color(0.0, 0.388, 0.778, 1.0)
		Global.bonus.SMALL_BALL: 
			skin.color = Color(0.429, 0.706, 1.0, 1.0)
		Global.bonus.SMALL_RAMP:
			skin.color = Color(0.81, 0.669, 0.905, 1.0)
		Global.bonus.BIG_RAMP:
			skin.color = Color(0.582, 0.255, 1.0, 1.0)
		Global.bonus.FAST_BALL:
			skin.color = Color(0.0, 0.802, 0.114, 1.0)
		Global.bonus.SLOW_BALL:
			skin.color = Color(0.933, 0.0, 0.035, 1.0)
		Global.bonus.LIFE:
			skin.color = Color(1.0, 0.509, 0.76, 1.0)

func _on_pickup_body_entered(body: Node2D) -> void:
	if body.name == "Ramp":
		if !Global.active_bonuses.has(type):
			Global.active_bonuses.append(type)
		
		Global.bonus_added.emit(type)
		self.queue_free()
