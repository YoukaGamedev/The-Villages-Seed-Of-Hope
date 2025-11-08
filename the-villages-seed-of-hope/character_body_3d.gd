extends CharacterBody3D
signal player_died

@export_group("Camera")
@export_range(0.0, 1.0) var mouse_sensitivity := 0.25

@export_group("Movement")
@export var move_speed := 5.0
@export var accel := 20.0
@export var rotation_speed := 12.0
@export var jump_impulse := 12.0
@export var max_health := 100
@export var sprint_multiplier := 1.8


var _camera_input_direction := Vector2.ZERO
var last_movement_direction := Vector3.BACK
var gravity := -30.0
var hintA = false
var current_health := max_health
var is_attacking := false
var attack_duration := 1.6 # durasi animasi pukulan
var attack_timer := 0.0
var is_sprinting := false
var climbing := false
var climb_speed := 4.0


@onready var camera: Node3D = %Camera
@onready var camera_3d: Camera3D = %Camera3D
@onready var body: Node3D = %Bodyv2
@onready var hint: Label = $UI/hint
@onready var progress_bar: ProgressBar = $UI/ProgressBar


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	hint.visible = false
	progress_bar.max_value = max_health
	progress_bar.value = current_health

func _unhandled_input(event: InputEvent) -> void:
	var is_camera_motion := (
		event is InputEventMouseMotion and Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED
	)
	if is_camera_motion:
		_camera_input_direction = event.screen_relative * mouse_sensitivity
		

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pukul") and not is_attacking:
		start_attack()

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
	
	is_sprinting = Input.is_action_pressed("lari")
	var speed = move_speed
	if is_sprinting:
		speed *= sprint_multiplier
	
	var y_velocity := velocity.y
	velocity.y = 0.0
	velocity = velocity.move_toward(move_direction * speed, accel * delta)
	if climbing:
		var climb_input := Input.get_action_strength("atas") - Input.get_action_strength("bawah")
		velocity.y = climb_input * climb_speed
	else:
		velocity.y = y_velocity + gravity * delta

	
	var is_starting_jump := Input.is_action_just_pressed("ui_accept") and is_on_floor()
	if is_starting_jump:
		velocity.y += jump_impulse
		
		# Cek apakah sedang sprint


	
	move_and_slide()
	
	if move_direction.length() > 0.2:
		last_movement_direction = move_direction
	var target_angle := Vector3.BACK.signed_angle_to(last_movement_direction, Vector3.UP) 
	body.global_rotation.y = lerp_angle(body.rotation.y, target_angle, rotation_speed * delta)
	
	if is_attacking:
		attack_timer -= delta
		if attack_timer <= 0.0:
			is_attacking = false
	else:
		if is_on_floor():
			var ground_speed := velocity.length()
			if climbing:
				body.idle()
			elif ground_speed > 0.0:
				if is_sprinting:
					body.run()
				else:
					body.walk()
			else:
				body.idle()



func hintShow():
	hintA = true
	hint.visible = true
	$UI/hint/hint.play("in")

func hintHide():
	hintA = false
	hint.visible = false
	$UI/hint/hint.play("out")

func start_attack():
	is_attacking = true
	attack_timer = attack_duration
	body.punch()  # pastikan method ini memutar animasi pukulan

func die() -> void:
	# Nonaktifkan kontrol dan atur status player
	emit_signal("player_died")
	set_physics_process(false)  # Nonaktifkan proses fisik player

	# Mainkan animasi mati atau proses lainnya (misalnya animasi mati)
	visible = false
	progress_bar.visible = false


# Fungsi untuk menangani damage, efek terpental, dan animasi progres bar
func take_damage(amount: int) -> void:
	current_health -= amount
	current_health = clamp(current_health, 0, max_health)
	
	var tween = create_tween()
	
	# Menggunakan tween untuk mengubah progres bar secara halus
	tween.tween_property(progress_bar, "value", current_health, 0.2)  # Durasi animasi 0.2 detik
	
	if current_health <= 0:
		die()
	
	# Efek terpental dengan tween
	var knockback_direction = (position - body.position).normalized()  # Menghitung arah terpental
	var knockback_force = 5.0  # Tentukan seberapa kuat terpental

	# Gunakan tween untuk posisi yang lebih smooth
	tween.tween_property(self, "position", position + knockback_direction * knockback_force, 0.2)  # Durasi 0.2 detik
