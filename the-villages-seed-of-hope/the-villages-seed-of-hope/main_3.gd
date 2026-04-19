extends Node3D

@onready var transition = $transition
@onready var pause = $pause
var paused = false
@onready var mc = $MC
@onready var guidance = $Guidance
@onready var color_rect = $transition/ColorRect
@onready var enemy = $Enemy
@onready var babi = $babi
@onready var segel = $Segel
@onready var inventori = $inventori


func _ready():
	
	Engine.time_scale = 1
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
	transition.play("fade_in")
	await transition.animation_finished
	color_rect.visible = false
	
	


func _physics_process(_delta):
	
	
	if Input.is_action_just_pressed("inventori"):
		inventori.visible = true
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	
	get_tree().call_group("Enemy", "update_target_location",mc.global_position)
	
	if Input.is_action_just_pressed("pause"):
		pauseMenu()

func pauseMenu():
	if paused:
		pause.hide()
		Engine.time_scale = 1
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	else:
		pause.show()
		Engine.time_scale = 0
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE



func _on_static_body_3d_body_entered(body):
	if body.name == "MC":
		get_tree().change_scene_to_file("res://game_over.tscn")


func _on_duri_body_entered(body):
	if body.name == "MC":
		get_tree().change_scene_to_file("res://game_over.tscn")
