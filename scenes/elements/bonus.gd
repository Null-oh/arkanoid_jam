extends RigidBody2D

var type : Global.bonus

#temporary
@onready var skin: ColorRect = $skin
var timer : float = 0.0

func _ready() -> void:
	print("BONUS READY: ", type)
	match type: #skin
		Global.bonus.BIG_BALL: 
			skin.color = Color(0.929, 0.0, 0.227, 1.0)
		Global.bonus.SMALL_BALL: 
			skin.color = Color(1.0, 0.773, 0.157, 1.0)


func _on_pickup_body_entered(body: Node2D) -> void:
	if body.name == "Ramp":
		if !Global.active_bonuses.has(type):
			Global.active_bonuses.append(type)
		
		Global.bonus_added.emit(type)
		self.queue_free()
