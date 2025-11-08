extends Node3D



@onready var transition = $transition
@onready var pause = $pause
var paused = false
@onready var mc = $MC
@onready var guidance = $Guidance
@onready var color_rect = $transition/ColorRect
@onready var inventori = $inventori




func _ready():
	Engine.time_scale = 1
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
	transition.play("fade_in")
	await transition.animation_finished
	color_rect.visible = false
	
	


func _process(delta):
	if Input.is_action_just_pressed("inventori"):
		inventori.visible = true
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		
		if Input.is_action_just_pressed("pause"):
			pauseMenu()
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func pauseMenu():
	if paused:
		pause.hide()
		Engine.time_scale = 1
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	else:
		pause.show()
		Engine.time_scale = 0
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
