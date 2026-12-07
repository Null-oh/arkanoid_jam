extends Node2D

@onready var pause: MarginContainer = $CanvasLayer/pause

func _ready() -> void:
	pause.visible = false

func _on_pause_button_pressed() -> void:
	pause.visible = !pause.visible

func _on_back_pressed() -> void:
	pause.visible = false

func _on_settings_pressed() -> void:
	pass # Replace with function body.

func _on_exit_pressed() -> void:
	print("ON MAIN device = ", Global.device)
	match Global.device:
		"mobile":
			get_tree().quit()
		"pc":
			get_tree().change_scene_to_file("res://scenes/start.tscn")

func _on_endless_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/levels/endless.tscn")

func _on_lvl_1_pressed() -> void:
	pass # Replace with function body.
	#дописать
