extends Node

#general game info
var endless_record : int

var levels : Array[int] #все уровни, которые добавили в игру (по номерам для простоты)
var completed_levels : Array[int]

func set_next_level(previous_level: int):
	match previous_level:
		1:
			pass
		2:
			pass
		3:
			pass

#level info
var broken_bricks : Dictionary[String, int]
var current_goal : Dictionary[String, int]
var endless_goal : Dictionary[String, int]
var endless_score : int = 0
var extra_lives : int = 2

enum bonus {
	BIG_BALL,
	SMALL_BALL,
	THREE_BALLS,
	STICKY_BALL,
	BIG_RAMP,
	SMALL_RAMP,
	STICKY_RAMP,
	DED,
	LIFE
}
var active_bonuses : Array[bonus]
signal bonus_added(bonus_name : bonus)
signal bonus_ended(bonus_name : bonus)

func _ready() -> void:
	bonus_added.connect(log_bonus_added)
	bonus_ended.connect(log_bonus_ended)

func log_bonus_added(t: bonus) -> void:
	print("[SIGNAL] Global.bonus_added: ", bonus.keys()[t])
	
	match t:
		bonus.BIG_BALL:
			if active_bonuses.has(bonus.SMALL_BALL):
				active_bonuses.erase(bonus.SMALL_BALL)
		bonus.SMALL_BALL:
			if active_bonuses.has(bonus.BIG_BALL):
				active_bonuses.erase(bonus.BIG_BALL)
			active_bonuses.erase(bonus.SMALL_BALL)
			#small_ball - это обычный шарик, не храним лишние переменные
		bonus.BIG_RAMP:
			if active_bonuses.has(bonus.SMALL_RAMP):
				active_bonuses.erase(bonus.SMALL_RAMP)
		bonus.SMALL_RAMP:
			if active_bonuses.has(bonus.BIG_RAMP):
				active_bonuses.erase(bonus.BIG_RAMP)
			active_bonuses.erase(bonus.SMALL_RAMP)

func log_bonus_ended(t: bonus) -> void:
	print("[SIGNAL] Global.bonus_ended: ", bonus.keys()[t])

func get_goal_progress() -> float:
	var total : int = 0
	var have : int = 0
	
	for brick in current_goal:
		total += current_goal[brick]
		have += mini(broken_bricks.get(brick, 0), current_goal[brick])
	
	if total == 0:
		return 0.0
	return float(have) / float(total)

#save info
var device : String = "":
	set(value):
		if device != value:
			print("DEVICE changed from ", device, " to ", value)
			device = value


var tutorial : bool #0 - not seen, 1 - seen
var sound_volume : float = 100.0
var music_volume : float = 100.0
const SAVE_PATH = "user://savegame.json"

#load info
var loading_screen_path = "res://scenes/utility/loading_screen.tscn"
#при каждом переходе со сцены передаём нужную следующую сюда
var loading_scene_path = ""

func reset_current():
	broken_bricks.clear()
	current_goal.clear()
	endless_goal.clear()
	extra_lives = 2
	active_bonuses = []

func reset_whole():
	device = ""
	tutorial = false
	endless_record = 0
	completed_levels = []

func save_game():
	var data : Dictionary = {
		"device": device,
		"tutorial": tutorial,
		"endless_record": endless_record,
		"completed_levels": completed_levels,
		"sound_volume": sound_volume,
		"music_volume": music_volume
	}
	
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	
	file.store_string(JSON.stringify(data))
	
	file.close()

func load_game():
	if not FileAccess.file_exists(SAVE_PATH):
		print("NO SAVE FILE")
		return
	
	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	
	var text_data = file.get_as_text()
	file.close()
	
	var data = JSON.parse_string(text_data)
	
	#if data != TYPE_DICTIONARY:
	if !data:
		print("ERROR WHILE LOADING GAME")
		return
	else:
		if !data["device"]:
			device = ""
		else:
			device = data["device"]
		
		if !data["tutorial"]:
			tutorial = 0
		else:
			tutorial = data["tutorial"]
		
		if !data["endless_record"]:
			endless_record = 0
		else:
			endless_record = data["endless_record"]
		
		if !data["completed_levels"]:
			completed_levels = []
		else:
			completed_levels = data["completed_levels"]
		
		if !data["sound_volume"]:
			sound_volume = 100.0
		else:
			sound_volume = data["sound_volume"]
		
		if !data["music_volume"]:
			music_volume = 100.0
		else:
			music_volume = data["music_volume"]
