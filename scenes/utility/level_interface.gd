extends CanvasLayer

@onready var start = $start
signal begin #присоединить к уровню
@onready var fail = $fail
@onready var win = $win
var is_won : bool = false
@onready var pause = $pause

@onready var progress_jar = $header/MarginContainer/HBoxContainer/progress_jar
@onready var goal_info = $header/MarginContainer/HBoxContainer/goal_info
@onready var lives_label = $header/MarginContainer/HBoxContainer/right_side/HBoxContainer/lives_label

var parent #родитель - нода уровня, берём оттуда номер уровня
var next_scene_path : String = "res://scenes/main.tscn"
var extra_lives : int

var visible_bricks = []

func _ready():
	start.visible = true
	fail.visible = false
	win.visible = false
	pause.visible = false
	
	extra_lives = Global.extra_lives
	progress_jar.max_value = 1.0
	progress_jar.value = 0.0
	Global.brick_broken.connect(set_current_goal_progress)
	
	parent = get_parent()
	if parent:
		if parent.has_signal("super_ded"):
			parent.super_ded.connect(totally_ded)
		if parent.level_number and parent.level_number != 0:
			match parent.level_number:
				1:
					next_scene_path = "res://scenes/levels/lvl_2.tscn"
				2:
					next_scene_path = "res://scenes/levels/lvl_3.tscn"
				3:
					next_scene_path = "res://scenes/levels/lvl_4.tscn"
				4:
					next_scene_path = "res://scenes/levels/lvl_5.tscn"
				5:
					next_scene_path = "res://scenes/levels/lvl_6.tscn"
				6:
					pass
				7:
					pass
				8:
					pass
	
	set_new_page()
	set_progress_goal()

func _process(_delta):
	lives_label.text = str(Global.extra_lives)
	#progress_jar.value = Global.get_goal_progress() * 100.0
	
	if !is_won:
		if Global.current_goal == {}:
			return
		else:
			win.visible = check_for_win()

func set_current_goal_progress():
	progress_jar.value = Global.get_goal_progress()
	print("[lvl interface] progress set: ", progress_jar.value)
	print("[lvl interface] max value: ", progress_jar.max_value)

func check_for_win():
	for brick in Global.current_goal:
		if Global.broken_bricks.get(brick, 0) < Global.current_goal[brick]:
			return false
	is_won = true
	return true

func set_progress_goal():
	progress_jar.value = 0
	#progress_jar.max_value = 0
	#for child in goal_info.get_children():
		#progress_jar.max_value += child.amount
	print("[lvl interface] max_jar = ", progress_jar.max_value)
	print("[lvl interface] after goal set global goal: ", Global.current_goal)

func set_new_page():
	pass

func totally_ded():
	extra_lives -= 1
	if extra_lives <= 0:
		fail.visible = true
		Engine.time_scale = 0

func _on_retry_pressed():
	Global.reset_current()
	get_tree().reload_current_scene()

func _on_exit_pressed():
	Global.reset_current()
	get_tree().change_scene_to_file("res://scenes/main.tscn")

func _on_temp_start_pressed():
	start.visible = false
	Engine.time_scale = 1
	begin.emit()

func _on_next_pressed():
	Global.reset_current()
	get_tree().change_scene_to_file(next_scene_path)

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
