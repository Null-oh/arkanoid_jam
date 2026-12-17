extends CanvasLayer
#это интерфейс бесконечного режима

@onready var start = $start
@onready var record_label: Label = $start/NinePatchRect/VBoxContainer/record_label

signal begin #присоединить к уровню
@onready var fail = $fail
@onready var pause = $pause
@onready var score_label: Label = $header/MarginContainer/HBoxContainer/progress_jar/score_label

@onready var progress_jar = $header/MarginContainer/HBoxContainer/progress_jar
@onready var goal_info = $header/MarginContainer/HBoxContainer/goal_info

var goal_slots = []
var current_goal : Dictionary = {}

@onready var lives_label = $header/MarginContainer/HBoxContainer/right_side/HBoxContainer/lives_label
var parent
var extra_lives : int

var goal_complete : bool = false #когда выполняется цель, создаётся следующая
var current_goal_ingredients = []
@onready var markers: Node = $"../markers"
@onready var bricks: Node = $"../bricks"
@onready var brick_scene = preload("res://scenes/elements/brick.tscn")

func _ready():
	start.visible = true
	record_label.text = str(Global.endless_record)
	fail.visible = false
	pause.visible = false
	
	extra_lives = Global.extra_lives
	progress_jar.max_value = 1.0
	progress_jar.value = 0.0
	Global.brick_broken.connect(set_current_goal_progress)
	
	parent = get_parent()
	
	if parent:
		if parent.has_signal("super_ded"):
			parent.super_ded.connect(totally_ded)
	
	for i in goal_info.get_children():
		i.endless = true
	
	create_goal() #первая цель
	create_page()

func _process(_delta):
	lives_label.text = str(Global.extra_lives)
	#progress_jar.value = Global.get_endless_progress()
	score_label.text = str(Global.endless_score)
	
	if bricks.get_children().size() == 0:
		create_page()
	
	if check_completion():
		create_goal()
		Global.endless_score += 1
		Global.broken_bricks.clear()
		goal_complete = false

func set_current_goal_progress():
	progress_jar.value = Global.get_endless_progress()
	print("[endl interface] progress set: ", progress_jar.value)
	print("[endl interface] max value: ", progress_jar.max_value)


func set_progress_goal():
	progress_jar.value = 0
	progress_jar.max_value = 0
	for child in goal_info.get_children():
		progress_jar.max_value += child.amount

func create_goal():
	current_goal_ingredients.clear()
	
	var ingredient
	var amount
	var ingredients = Global.all_ingredients #strings
	
	for child in goal_info.get_children():
		amount = randi_range(1, 5)
		ingredient = ingredients.pick_random()
		ingredients.erase(ingredient)
		current_goal_ingredients.append(ingredient)
		
		child.amount = amount
		child.ingredient = ingredient
		child.set_slot()
	
	print("[endless interface] goal = ", Global.endless_goal)
	#set_progress_goal()

func create_page():
	var page_bricks_number = randi_range(3, 11) #сколько кирпичей на этом листе
	var unused_markers = []
	var counter = randi_range(1, 5)
	
	for mark in markers.get_children():
		unused_markers.append(mark.global_position)
	
	for i in page_bricks_number:
		await get_tree().process_frame
		
		var picked_mark = unused_markers.pick_random()
		unused_markers.erase(picked_mark)
		
		var brick_instance = brick_scene.instantiate()
		bricks.call_deferred("add_child", brick_instance)
		brick_instance.global_position = picked_mark
		
		if counter > 0:
			brick_instance.ingredient = current_goal_ingredients.pick_random()
			counter -= 1
		else:
			brick_instance.ingredient = Global.all_ingredients.pick_random()
		
		brick_instance.sugar_coma = randi_range(0, 1)

func check_completion():
	if Global.endless_goal.is_empty():
		return false
	for brick in Global.endless_goal:
		if Global.broken_bricks.get(brick, 0) < Global.endless_goal[brick]:
			return false
	goal_complete = true
	return true

func totally_ded():
	extra_lives -= 1
	if extra_lives <= 0:
		fail.visible = true
		Global.endless_record = Global.endless_score
		Engine.time_scale = 0

func _on_retry_pressed():
	Global.reset_current()
	#Global.loading_scene_path = "res://scenes/levels/endless.tscn"
	#get_tree().change_scene_to_file("res://scenes/utility/loading_screen.tscn")
	get_tree().reload_current_scene()

func _on_exit_pressed():
	Global.reset_current()
	
	#Global.loading_scene_path = "res://scenes/main.tscn"
	#get_tree().change_scene_to_file("res://scenes/utility/loading_screen.tscn")
	get_tree().change_scene_to_file("res://scenes/main.tscn")

func _on_temp_start_pressed():
	start.visible = false
	Engine.time_scale = 1
	begin.emit()

func _on_resume_pressed() -> void:
	Engine.time_scale = 1
	pause.visible = false

func _on_pause_pressed() -> void:
	match pause.visible:
		true:
			Engine.time_scale = 1
			pause.visible = false
		false:
			Engine.time_scale = 0
			pause.visible = true

func _on_restart_pressed() -> void:
	Global.reset_current()
	get_tree().reload_current_scene()
	#Global.loading_scene_path = "res://scenes/levels/endless.tscn"
	#get_tree().change_scene_to_file("res://scenes/utility/loading_screen.tscn")
