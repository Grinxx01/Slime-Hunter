extends Control

@onready var menu = $"../../"
@onready var resume_button = $PanelContainer/VBoxContainer/resum
@onready var restart_button = $PanelContainer/VBoxContainer/restart
@onready var quit_button = $PanelContainer/VBoxContainer/quit


func _input(event):
	if event is InputEventScreenTouch and event.pressed:
		var touch_position = event.position

		if restart_button.get_global_rect().has_point(touch_position):
			_on_restart_pressed()

		elif quit_button.get_global_rect().has_point(touch_position):
			_on_quit_pressed()

func resume():
	menu.pause_Menu()

func paused():
	get_tree().paused = true


func _on_resume_pressed():
	resume()


func _on_restart_pressed():
	get_tree().paused = false
	get_tree().reload_current_scene()


func _on_quit_pressed():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://menu.tscn")

