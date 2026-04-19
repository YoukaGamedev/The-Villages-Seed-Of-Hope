extends Control

@onready var pause = $"."
@onready var audio = $AudioStreamPlayer
@onready var inv = $inv

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _on_quit_pressed():
	audio.play()
	await audio.finished
	get_tree().change_scene_to_file("res://scene/loading.tscn")
	LoadingManager.load_scene("res://menu.tscn")


func _on_restart_pressed():
	audio.play()
	await audio.finished
	var current_scene_path = get_tree().current_scene.scene_file_path
	get_tree().change_scene_to_file("res://scene/loading.tscn")
	LoadingManager.load_scene(current_scene_path)


func _on_resume_pressed():
	audio.play()
	await audio.finished
	pause.visible = false
	Engine.time_scale = 1
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	$"../../BGS".play()
	$"../../bs".play()
