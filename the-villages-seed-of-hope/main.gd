extends Node3D

@onready var transition = $transition
@onready var pause = $HUD/pause
@onready var guidance = $Guidance
@onready var color_rect = $transition/ColorRect
@onready var inventori = $HUD/inventori
@onready var game_over: Control = $HUD/gameOver
@onready var player = get_tree().current_scene.find_child("MC")

var paused = false

func _ready():
	Engine.time_scale = 1
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
	transition.play("fade_in")
	await transition.animation_finished
	color_rect.visible = false
	
	player.connect("player_died", Callable(self, "_on_player_died"))
	
	pause.visible = false

func _physics_process(_delta):
	
	if Input.is_action_just_pressed("inventori"):
		inventori.visible = true
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	
	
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
		$BGS.stop()

func _on_player_died():
	#await get_tree().create_timer(0.3).timeout
	game_over.visible = true
	Engine.time_scale = 0
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _on_duri_body_entered(body: Node3D) -> void:
	_on_player_died()


func _on_static_body_3d_body_entered(body: Node3D) -> void:
	_on_player_died()
