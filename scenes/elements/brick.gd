extends StaticBody2D

@onready var temp_texture: ColorRect = $temp_texture
@onready var texture_actual: TextureRect = $texture_actual
@onready var sugar_coma_texture: TextureRect = $sugar_coma

@onready var bound_shape: CollisionShape2D = $bound_shape
@onready var collision: Area2D = $collision

@export var sugar_coma : bool = false

@export_enum("apple",
	"sugar",
	"watermelon",
	"cherry",
	"walnut",
	"pear",
	"blackberry",
	"strawberry",
	"lemon",
	"raspberry",
	"almond",
	"plum",
	"hazelnut",
	"rosehip") var ingredient : String

@warning_ignore("int_as_enum_without_cast")
@warning_ignore("int_as_enum_without_match")
var bonus : Global.bonus = -1

var bonus_scene = preload("res://scenes/elements/bonus.tscn")
var bonus_instance

func _ready():
	texture_actual.texture = Global.bricks_preloads[ingredient]
	
	match sugar_coma:
		false:
			sugar_coma_texture.queue_free()
			collision.monitoring = true
		true: 
			collision.monitoring = false
	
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
			#print("ON BRICK bonus = ", bonus, ", brick ", self.name)
			bonus_instance = bonus_scene.instantiate()
			bonus_instance.type = bonus
			get_parent().call_deferred("add_child", bonus_instance)
			bonus_instance.position = self.position
		
		Global.brick_broken.emit()
		self.queue_free()

func _on_sugar_collision_body_entered(body: Node2D) -> void:
	if body.name == "Ball":
		sugar_coma_texture.queue_free()

func _on_sugar_collision_body_exited(body: Node2D) -> void:
	if body.name == "Ball":
		await get_tree().process_frame
		collision.monitoring = true

func on_bonus_added(t: Global.bonus):
	if t == Global.bonus.BIG_BALL:
		bound_shape.set_deferred("disabled", true)

func on_bonus_ended(t: Global.bonus):
	if t == Global.bonus.SMALL_BALL:
		bound_shape.set_deferred("disabled", false)
