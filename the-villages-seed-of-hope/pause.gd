extends Control

@onready var pause = $"."
@onready var audio = $AudioStreamPlayer
@onready var inv = $inv


var main = preload("res://main.tscn")
var load2 = preload("res://loading2.tscn")

func _ready():
	inv.play()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _on_quit_pressed():
	audio.play()
	await audio.finished
	get_tree().change_scene_to_packed(load2)


func _on_restart_pressed():
	audio.play()
	await audio.finished
	get_tree().change_scene_to_packed(main)


func _on_resume_pressed():
	audio.play()
	await audio.finished
	pause.visible = false
	Engine.time_scale = 1
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
