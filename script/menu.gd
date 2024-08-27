extends Control

@onready var play_button = $MarginContainer/HBoxContainer/VBoxContainer/Play
@onready var settings_button = $MarginContainer/HBoxContainer/VBoxContainer/Settings
@onready var exit_button = $MarginContainer/HBoxContainer/VBoxContainer/Exit

func _input(event):
	if event is InputEventScreenTouch and event.pressed:
		var touch_position = event.position
		
		if play_button.get_global_rect().has_point(touch_position):
			_on_play_pressed()

		elif settings_button.get_global_rect().has_point(touch_position):
			_on_settings_pressed()

		elif exit_button.get_global_rect().has_point(touch_position):
			_on_exit_pressed()


func _on_play_pressed():
	get_tree().change_scene_to_file("res://main_node.tscn")


func _on_settings_pressed():
	pass # Replace with function body.


func _on_exit_pressed():
	get_tree().quit()
