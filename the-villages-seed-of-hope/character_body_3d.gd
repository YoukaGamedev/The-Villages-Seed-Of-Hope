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

@onready var debug: Label = $UI/Debug
@onready var camera: Node3D = %Camera
@onready var camera_3d: Camera3D = %Camera3D
@onready var body: Node3D = %Bodyv2
@onready var progress_bar: ProgressBar = $UI/ProgressBar
@onready var kroco = get_tree().current_scene.find_child("Kroco")
@onready var damage_flash: ColorRect = $UI/DamageFlash

var _camera_input_direction := Vector2.ZERO
var last_movement_direction := Vector3.BACK
var gravity := -30.0
var current_health := max_health
var is_attacking := false
var attack_duration := 0.5 # durasi animasi pukulan
var attack_timer := 0.0
var is_sprinting := false
var climbing := false
var climb_speed := 4.0
var can_move := true
var is_standing := false
var invincible := false
var invincible_time := 0.0


func _ready() -> void:
	DManager.player = self
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	progress_bar.max_value = max_health
	progress_bar.value = current_health

func log_debug(text: String):
	debug.text = text


func _unhandled_input(event: InputEvent) -> void:
	var is_camera_motion := (
		event is InputEventMouseMotion and Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED
	)
	if is_camera_motion:
		_camera_input_direction = event.screen_relative * mouse_sensitivity
		

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pukul") and not is_attacking:
		start_attack()

func useCone():
	body.cone.visible = true

func flash_damage():
	if not damage_flash:
		return
	
	damage_flash.color.a = 0.6  # intensitas merah
	
	var tween = create_tween()
	tween.tween_property(
		damage_flash,
		"color:a",
		0.0,
		0.25
	).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)


func add_hp(amount: int):
	if current_health <= 0:
		return

	var old_hp = current_health
	current_health = clamp(current_health + amount, 0, max_health)

	var tween = create_tween()
	tween.tween_property(
		progress_bar,
		"value",
		current_health,
		0.2
	)

	log_debug("🧪 Heal +" + str(amount) + " | HP: " + str(old_hp) + " → " + str(current_health))

#func add_atk(amount: int):
	#atk += amount
	#print("ATK:", atk)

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
		set_invincible(0.4)
		
	move_and_slide()
	
	if move_direction.length() > 0.2:
		last_movement_direction = move_direction
	var target_angle := Vector3.BACK.signed_angle_to(last_movement_direction, Vector3.UP) 
	body.global_rotation.y = lerp_angle(body.rotation.y, target_angle, rotation_speed * delta)
	
	if is_standing:
		velocity = Vector3.ZERO
		move_speed = 0.0
		return
	
	if is_attacking:
		attack_timer -= delta
		velocity = Vector3.ZERO
		if attack_timer <= 0.0:
			is_attacking = false
			can_move = true
		return   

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
		
	if invincible:
		invincible_time -= delta
		if invincible_time <= 0:
			invincible = false

func set_invincible(duration: float):
	invincible = true
	invincible_time = duration

func is_invincible() -> bool:
	return invincible

func start_attack():
	is_attacking = true
	can_move = false
	attack_timer = attack_duration
	body.punch()   # animasi attack
	
	#log_debug("👊 Player menyerang")

func stand():
	is_standing = true
	can_move = false
	is_attacking = false
	velocity = Vector3.ZERO
	body.idle()   # animasi diam

func unstand():
	is_standing = false
	can_move = true
	move_speed = 5.0

func die() -> void:
	$Belch1.play()
	emit_signal("player_died")
	set_physics_process(false)  
	
	log_debug("Game Over")
	
	visible = false
	progress_bar.visible = false

func knockback():
	if not kroco:
		return
		
	var dir = (global_position - kroco.global_position).normalized()
	dir.y = 0
	velocity += dir * 2.0

# Fungsi untuk menangani damage, efek terpental, dan animasi progres bar
func take_damage(amount: int) -> void:
	if is_invincible():
		return
	
	flash_damage() # 🔴 EFEK MERAH
	$CoughShort.play()
	current_health -= amount
	current_health = clamp(current_health, 0, max_health)
	
	var tween = create_tween()
	var old_hp = current_health
	
	log_debug("💥 Damage -" + str(amount) + " | HP: " + str(old_hp) + " → " + str(current_health))
	
	tween.tween_property(progress_bar, "value", current_health, 0.2)  # Durasi animasi 0.2 detik
	
	if current_health <= 0:
		log_debug("☠️ PLAYER MATI")
		die()

	var knockback_direction = (position - body.position).normalized()  # Menghitung arah terpental
	var knockback_force = 1.7  # Tentukan seberapa kuat terpental
	tween.tween_property(self, "position", position + knockback_direction * knockback_force, 0.2)  # Durasi 0.2 detik
