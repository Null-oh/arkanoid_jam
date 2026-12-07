extends TabContainer

@onready var first: TabBar = $first
@onready var second: TabBar = $second
@onready var third: TabBar = $third

func _ready() -> void:
	current_tab = 0
	
	disable_content(second)
	disable_content(third)

func _process(_delta: float) -> void:
	match current_tab:
		0:
			if is_empty(first):
				enable_content(second)
				current_tab = 1
		1: 
			if is_empty(second):
				enable_content(third)
				current_tab = 2


func is_empty(tab) -> bool:
	return tab.find_children("*","StaticBody2D", true).size() == 0

func disable_content(tab):
	for i in tab.find_children("*","StaticBody2D", true):
		i.process_mode = Node.PROCESS_MODE_DISABLED

func enable_content(tab):
	for i in tab.find_children("*","StaticBody2D", true):
		i.process_mode = Node.PROCESS_MODE_ALWAYS
