extends StaticBody2D

@onready var temp_texture: ColorRect = $temp_texture
@onready var bound_shape: CollisionShape2D = $bound_shape

@export_enum("sugar", "apple") var ingredient : String

var bonus : Global.bonus = -1
var bonus_scene = preload("res://scenes/elements/bonus.tscn")
var bonus_instance

func _ready():
	match ingredient:
		"sugar": temp_texture.color = Color(0.848, 0.76, 0.846, 1.0)
		"apple": temp_texture.color = Color(0.946, 0.382, 0.392, 1.0)
	
	#для прозрачности только (получаем инфу снаружи)
	Global.bonus_added.connect(on_bonus_added)
	
	Global.bonus_ended.connect(on_bonus_ended)
	Global.bonus_added.connect(on_bonus_ended)
	
	bound_shape.set_deferred("disabled", false)

func _on_collision_body_entered(body: Node2D) -> void:
	if body.name == "Ball":
		if Global.broken_bricks.has(ingredient):
			Global.broken_bricks[ingredient] += 1
		else:
			Global.broken_bricks[ingredient] = 1
		
		if bonus >= 0:
			bonus_instance = bonus_scene.instantiate()
			bonus_instance.type = bonus
			get_parent().call_deferred("add_child", bonus_instance)
			#get_parent().add_child(bonus_instance)
			bonus_instance.global_position = self.global_position
		
		self.queue_free()

func on_bonus_added(t: Global.bonus):
	if t == Global.bonus.BIG_BALL:
		bound_shape.set_deferred("disabled", true)

func on_bonus_ended(t: Global.bonus):
	if t == Global.bonus.SMALL_BALL:
		bound_shape.set_deferred("disabled", false)
