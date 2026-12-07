extends Node2D

@export var level_number : int = 0

##Сюда вставить "stages" со всеми кирпичами
@export var bricks : TabContainer

@export_category("BONUSES")
@export var BIG_BALL : int = 0
@export var SMALL_BALL : int = 0
@export var THREE_BALLS : int = 0
@export var FAST_BALL : int = 0
@export var SLOW_BALL : int = 0
@export var BIG_RAMP : int = 0
@export var SMALL_RAMP : int = 0
@export var STICKY_RAMP : int = 0
@export var DED : int = 0
@export var LIFE : int = 0
var level_bonuses : Dictionary

var all_bricks : Array

@onready var boundries = $boundries
signal super_ded
@onready var interface = $interface

@onready var ball = $Ball
@onready var ramp = $Ramp

func _ready():
	interface.begin.connect(on_begin)
	boundries.ded.connect(on_death)
	
	level_bonuses = {
		"BIG_BALL" = BIG_BALL,
		"SMALL_BALL" = SMALL_BALL,
		"THREE_BALLS" = THREE_BALLS,
		"FAST_BALL" = FAST_BALL,
		"SLOW_BALL" = SLOW_BALL,
		"BIG_RAMP" = BIG_RAMP,
		"SMALL_RAMP" = SMALL_RAMP,
		"STICKY_RAMP" = STICKY_RAMP,
		"DED" = DED,
		"LIFE" = LIFE
	}
	
	all_bricks = bricks.find_children("*", "StaticBody2D", true)
	#print("ON LEVEL bonuses = ", level_bonuses)
	set_bonuses()

func on_begin():
	ball.start = true
	ramp.start = true

func on_death():
	super_ded.emit()
	ball.linear_velocity = Vector2.ZERO
	ball.start = true

func set_bonuses():
	var current_brick
	var random_bonus
	while true:
		if all_bricks.size() <= 0:
			return
		if level_bonuses.values().all(func(v): return v == 0):
			print("NO BONUSES")
			return
		
		current_brick = all_bricks.pick_random()
		random_bonus = level_bonuses.keys().pick_random()
		
		if level_bonuses[random_bonus] <= 0:
			continue
		else:
			level_bonuses[random_bonus] -= 1
			current_brick.bonus = Global.bonus[random_bonus]
			print("Brick ", current_brick, " set with ", random_bonus)
			all_bricks.erase(current_brick)
		
	
