extends CharacterBody3D

@export_group("Camera")
@export_range(0.0, 1.0) var mouse_sensitivity := 0.25

@export_group("Movement")
@export var move_speed := 8.0
@export var accel := 20.0
@export var rotation_speed := 12.0
@export var jump_impulse := 12.0

var _camera_input_direction := Vector2.ZERO
var last_movement_direction := Vector3.BACK
var gravity := -30.0

@onready var camera: Node3D = %Camera
@onready var camera_3d: Camera3D = %Camera3D
@onready var body: Node3D = %Bodyv2

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

#func _input(event: InputEvent) -> void:
	#if event.is_action_pressed(""):
		#Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	#if event.is_action_pressed("esc"):
		#Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _unhandled_input(event: InputEvent) -> void:
	var is_camera_motion := (
		event is InputEventMouseMotion and Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED
	)
	if is_camera_motion:
		_camera_input_direction = event.screen_relative * mouse_sensitivity
		

func _physics_process(delta: float) -> void:
	camera.rotation.x += _camera_input_direction.y * delta
	camera.rotation.x = clamp(camera.rotation.x, -PI / 6.0, PI / 3.0)
	camera.rotation.y -= _camera_input_direction.x * delta
	
	_camera_input_direction = Vector2.ZERO
	
	var raw_input := Input.get_vector("kiri","kanan","atas","bawah")
	var forward := camera_3d.global_basis.z
	var right := camera_3d.global_basis.x
	
	var move_direction :=  forward * raw_input.y + right * raw_input.x
	move_direction.y = 0.0
	move_direction = move_direction.normalized()
	
	var y_velocity := velocity.y
	velocity.y = 0.0
	velocity = velocity.move_toward(move_direction * move_speed, accel * delta)
	velocity.y = y_velocity + gravity * delta
	
	var is_starting_jump := Input.is_action_just_pressed("ui_accept") and is_on_floor()
	if is_starting_jump:
		velocity.y += jump_impulse
	
	move_and_slide()
	
	if move_direction.length() > 0.2:
		last_movement_direction = move_direction
	var target_angle := Vector3.BACK.signed_angle_to(last_movement_direction, Vector3.UP) 
	body.global_rotation.y = lerp_angle(body.rotation.y, target_angle, rotation_speed * delta)
	
	#if is_starting_jump:
		#body.jump()
	#elif not is_on_floor() and velocity.y < 0:
		#body.fall()
	if is_on_floor():
		var ground_speed := velocity.length()
		if ground_speed > 0.0:
			body.run()
		else:
			body.idle()
