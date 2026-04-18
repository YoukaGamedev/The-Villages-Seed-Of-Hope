extends Control

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _on_button_pressed():
	var current_scene_path = get_tree().current_scene.scene_file_path
	get_tree().change_scene_to_file("res://scene/loading.tscn")
	LoadingManager.load_scene(current_scene_path)

func _on_button_2_pressed():
	get_tree().change_scene_to_file("res://scene/loading.tscn")
	LoadingManager.load_scene("res://menu.tscn")
