extends Node2D

@onready var pause_menu = $CanvasLayer/Pause
var pause = false
var player_current_attack = false

func pause_Menu():
	if pause:
		pause_menu.hide()
		get_tree().paused = false
	else :
		pause_menu.show()
		get_tree().paused = true
	pause = !pause

func _on_pause_menu_pressed():
	pause_Menu()
