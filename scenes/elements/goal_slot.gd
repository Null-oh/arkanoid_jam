extends HBoxContainer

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

## Ввести 0, чтобы удалить слот
@export_range(0, 50, 1, "suffix:шт") var amount : int
@export var endless : bool = false

@onready var icon = $icon
@onready var quantity = $quantity

func _ready():
	if endless:
		return
	else:
		if amount == 0 or ingredient == "":
			self.queue_free()
			return
		set_slot()

func set_slot():
	icon.texture = Global.slots_preloads[ingredient]
	
	match endless:
		true:
			Global.endless_goal[ingredient] = amount
		false:
			Global.current_goal[ingredient] = amount

func _process(_delta):
	if Global.broken_bricks.has(ingredient):
		quantity.text = str(Global.broken_bricks[ingredient]) + "/" + str(amount)
	else:
		quantity.text = "0/" + str(amount)
