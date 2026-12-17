extends Node

@onready var boundries = $boundries
signal super_ded
@onready var interface = $endless_interface

@onready var ball = $Ball
@onready var ramp = $Ramp


func _ready():
	#Global.reset_current()
	interface.begin.connect(on_begin)
	boundries.ded.connect(on_death)

func on_begin():
	ball.start = true
	ramp.start = true

func on_death():
	super_ded.emit()
	ball.linear_velocity = Vector2.ZERO
	ball.start = true
