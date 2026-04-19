extends Control

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	$AudioStreamPlayer.play()


func _on_button_pressed():
	get_tree().change_scene_to_file("res://boss_r.tscn")


func _on_button_2_pressed():
	get_tree().change_scene_to_file("res://menu.tscn")
