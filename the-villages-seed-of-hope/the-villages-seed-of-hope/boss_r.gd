extends Node3D

@onready var transition = $transition
@onready var pause = $HUD/pause
@onready var mc = $MC
@onready var guidance = $HUD/Guidance
@onready var color_rect = $transition/ColorRect
@onready var inventori = $HUD/inventori
@onready var wall_1: StaticBody3D = $wall/wall1
@onready var wall_2: StaticBody3D = $wall/wall2
@onready var boss_trigger_area = $wall/arena
@onready var anomali: CharacterBody3D = $Anomali
@onready var game_over: Control = $HUD/gameOver


var in_boss_arena = false
var boss_defeated = false
var paused = false


func _ready():
	Engine.time_scale = 1
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
	transition.play("fade_in")
	await transition.animation_finished
	color_rect.visible = false
	
	anomali.connect("boss_defeated", Callable(self, "on_boss_defeated"))
	$wall/wall1/CollisionShape3D.disabled = true
	$wall/wall2/CollisionShape3D.disabled = true
	
	mc.connect("player_died", Callable(self, "_on_player_died"))
	
func _physics_process(_delta):
	
	if Input.is_action_just_pressed("inventori"):
		inventori.visible = true
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	
	get_tree().call_group("Enemy", "update_target_location",mc.global_position)
	
	if Input.is_action_just_pressed("pause"):
		pauseMenu()

func activate_boss_arena():
	wall_1.visible = true
	wall_2.visible = true
	$wall/wall1/CollisionShape3D.set_deferred("disabled", false)
	$wall/wall2/CollisionShape3D.set_deferred("disabled", false)

func deactivate_boss_arena():
	wall_1.visible = false
	wall_2.visible = false
	$wall/wall1/CollisionShape3D.set_deferred("disabled", true)
	$wall/wall2/CollisionShape3D.set_deferred("disabled", true)


func pauseMenu():
	if paused:
		pause.hide()
		Engine.time_scale = 1
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	else:
		pause.show()
		Engine.time_scale = 0
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _on_arena_body_entered(body: Node3D) -> void:
	if body.name == "MC" and not in_boss_arena:
		in_boss_arena = true
		activate_boss_arena()

func on_boss_defeated():
	boss_defeated = true
	deactivate_boss_arena()

func _on_player_died():
	await get_tree().create_timer(0.1).timeout
	game_over.visible = true
	Engine.time_scale = 0
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
