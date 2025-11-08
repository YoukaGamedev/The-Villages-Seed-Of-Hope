extends Node3D

@onready var transition = $transition
@onready var pause = $pause
var paused = false
@onready var mc = $MC
@onready var guidance = $Guidance
@onready var color_rect = $transition/ColorRect
@onready var inventori = $inventori
@onready var game_over: Control = $UI/gameOver


func _ready():
	Engine.time_scale = 1
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
	transition.play("fade_in")
	await transition.animation_finished
	color_rect.visible = false
	
	mc.connect("player_died", Callable(self, "_on_player_died"))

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

func _on_player_died():
	game_over.visible = true
	Engine.time_scale = 0
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
