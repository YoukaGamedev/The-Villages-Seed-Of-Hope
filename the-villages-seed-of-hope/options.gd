extends Control



@onready var transition = $"../transition"
var main = preload("res://main.tscn")
var load = preload("res://cutscene_1.tscn")
@onready var settings = $"../Settings"
@onready var audio = $AudioStreamPlayer
@onready var audio2 = $AudioStreamPlayer2


# Called when the node enters the scene tree for the first time.
func _ready():
	transition.play("fade_in")
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE



func _on_play_pressed():
	transition.play("fade_out")
	audio2.play()
	await audio2.finished
	get_tree().change_scene_to_packed(load)
	


func _on_settings_pressed():
	audio.play()
	settings.visible = true
	


func _on_quit_pressed():
	audio.play()
	await audio.finished
	get_tree().quit()


func _on_transition_animation_finished(anim_name):
	get_tree().change_scene_to_packed(main)
