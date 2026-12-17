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
	get_tree().change_scene_to_file("res://scenes/levels/lvl_1.tscn")

func _on_lvl_2_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/levels/lvl_2.tscn")

func _on_lvl_3_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/levels/lvl_3.tscn")

func _on_lvl_4_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/levels/lvl_4.tscn")

func _on_lvl_5_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/levels/lvl_5.tscn")

func _on_lvl_6_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/levels/lvl_6.tscn")

func _on_lvl_7_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/levels/lvl_1.tscn")

func _on_lvl_8_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/levels/lvl_1.tscn")
