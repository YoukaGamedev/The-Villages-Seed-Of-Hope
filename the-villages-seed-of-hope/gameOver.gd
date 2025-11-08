extends Control

func _ready():
	$AudioStreamPlayer.play()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _on_button_pressed():
	get_tree().change_scene_to_file("res://main_3.tscn")


func _on_button_2_pressed():
	get_tree().change_scene_to_file("res://menu.tscn")
