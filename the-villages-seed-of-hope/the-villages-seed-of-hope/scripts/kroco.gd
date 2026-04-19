extends CharacterBody3D

@export var speed := 3.0
@export var chase_speed := 4.5
@export var attack_range := 2.0
@export var hp := 100.0
@export var patrol_radius := 6.0
@export var circle_speed := 2.0
@export var retreat_distance := 2.0
@export var avoid_force := 10.0
@export var avoid_time := 0.4

@onready var agent: NavigationAgent3D = $NavigationAgent3D
@onready var body = $Body
@onready var hit_scan: Area3D = $HitScan
@onready var detector: Area3D = $PlayerDetector
@onready var progress_bar: ProgressBar = $Body/Bar/SubViewport/ProgressBar
@onready var bar: MeshInstance3D = $Body/Bar
@onready var wall_detector: RayCast3D = $Body/WallDetector


var avoid_cooldown := 0.0
var player: Node3D
var current_state := "idle"
var can_attack := true
var gravity := 9.8
var inRange := false
var patrol_target: Vector3
var circling_angle := 0.0
var retreat_timer := 0.0
var max_hp := 0
var is_attacking := false

func _ready() -> void:
	max_hp = hp
	progress_bar.max_value = max_hp
	progress_bar.value = hp
	bar.visible = false   # awalnya disembunyikan
	change_state("patrol")


func change_state(state: String):
	if current_state == "dead":
		return
	
	if current_state == state:
		return

	current_state = state
	print("Enemy state:", state)

	match state:
		"idle":
			body.idle()
		"patrol":
			body.walk()
		"chase":
			body.run()
		"initiate":
			body.prepare_attack()
		"attack":
			body.attack()
			is_attacking = true
		"retreat":
			body.backward()
		"dead":
			body.die()

func _physics_process(delta):
	
	if wall_detector.is_colliding() and wall_detector.get_collider() == player:
		avoid_cooldown = 0.0
	
	if player and current_state in ["chase", "initiate", "attack"]:
		look_at(
			Vector3(player.global_position.x, global_position.y, player.global_position.z),
			Vector3.UP
		)

	
	if player and global_position.distance_to(player.global_position) > 8.0:
		bar.visible = false
	
	if current_state == "dead":
		return
	
	match current_state:
		"idle":
			idle_state()
		"patrol":
			patrol_state(delta)
		"chase":
			chase_state(delta)
		"initiate":
			initiate_state(delta)
		"attack":
			attack_state(delta)
		"retreat":
			retreat_state(delta)
		"dead":
			pass
	
	# ===== GRAVITY =====
	if not is_on_floor():
		velocity.y -= gravity * delta
	else:
		if velocity.y < 0:
			velocity.y = -1
	
	move_and_slide()

func handle_wall_avoidance(delta):
	if not wall_detector.is_colliding():
		return false

	var collider = wall_detector.get_collider()
	if collider == player:
		return false

	# ===== NORMAL TEMBOK =====
	var normal = wall_detector.get_collision_normal()
	normal.y = 0
	normal = normal.normalized()

	# ===== PUTAR BADAN MENJAUH TEMBOK =====
	var target_angle = atan2(normal.x, normal.z)
	rotation.y = target_angle

	# ===== SET TARGET PATROL BARU =====
	var new_patrol_target = global_position + normal * patrol_radius
	agent.target_position = new_patrol_target
	patrol_target = new_patrol_target

	# ===== GERAK KE ARAH BARU =====
	velocity.x = normal.x * speed
	velocity.z = normal.z * speed

	return true


func idle_state():
	if player:
		change_state("chase")

func patrol_state(delta):
	if player:
		change_state("chase")
		return
	
	if handle_wall_avoidance(delta):
		return

	if agent.is_navigation_finished():
		var random_dir = Vector3(
			randf_range(-1, 1),
			0,
			randf_range(-1, 1)
		).normalized()

		patrol_target = global_position + random_dir * patrol_radius
		agent.target_position = patrol_target

	var next_pos = agent.get_next_path_position()
	var move_dir = next_pos - global_position
	move_dir.y = 0

	if move_dir.length() > 0.1:

		move_dir = move_dir.normalized()

		velocity.x = move_dir.x * speed
		velocity.z = move_dir.z * speed

		# ===== LOOK AT ARAH GERAK =====
		var target_angle = atan2(-move_dir.x, -move_dir.z)
		rotation.y = lerp_angle(rotation.y, target_angle, delta * 6.0)

	else:
		velocity.x = 0
		velocity.z = 0


func chase_state(delta):
	if not player:
		change_state("patrol")
		return
	
	if handle_wall_avoidance(delta):
		return

	$Belch3.play()
	agent.target_position = player.global_position
	var next_pos = agent.get_next_path_position()
	var dir = (next_pos - global_position).normalized()

	velocity.x = dir.x * chase_speed
	velocity.z = dir.z * chase_speed

	if global_position.distance_to(player.global_position) <= attack_range + 1.3:
		change_state("initiate")


func initiate_state(delta):
	if not player or not can_attack:
		return

	circling_angle += delta * circle_speed

	var offset = Vector3(cos(circling_angle), 0, sin(circling_angle)) * attack_range
	var target_pos = player.global_position + offset

	agent.target_position = target_pos
	var next_pos = agent.get_next_path_position()
	var dir = (next_pos - global_position).normalized()

	velocity.x = dir.x * speed
	velocity.z = dir.z * speed

	await get_tree().create_timer(1.2).timeout
	if current_state == "initiate":
		change_state("attack")


func attack_state(delta):
	if not player:
		change_state("patrol")
		return

	# ===== MAJU KE PLAYER =====
	var dir = (player.global_position - global_position).normalized()
	velocity.x = dir.x * chase_speed
	velocity.z = dir.z * chase_speed

	# ===== SERANG SEKALI =====
	if is_attacking:
		is_attacking = false
		can_attack = false

		# Delay sinkron dengan animasi attack
		await get_tree().create_timer(0.35).timeout
		hit_scan.monitoring = true

		await get_tree().create_timer(0.2).timeout
		hit_scan.monitoring = false

		await get_tree().create_timer(0.4).timeout
		change_state("retreat")

		await get_tree().create_timer(1.0).timeout
		can_attack = true

func retreat_state(delta):
	if not player:
		change_state("patrol")
		return

	var dir = (global_position - player.global_position).normalized()
	var retreat_pos = global_position + dir * retreat_distance

	agent.target_position = retreat_pos

	var next_pos = agent.get_next_path_position()
	var move_dir = (next_pos - global_position).normalized()

	velocity.x = move_dir.x * speed
	velocity.z = move_dir.z * speed

	retreat_timer += delta
	if retreat_timer >= 1.0:
		retreat_timer = 0.0
		change_state("chase")


func enter_dead_state():
	if current_state == "dead":
		return
	
	
	current_state = "dead"

	velocity = Vector3.ZERO
	body.die()

	bar.visible = false
	hit_scan.monitoring = false
	detector.monitoring = false
	agent.set_velocity(Vector3.ZERO)

	await get_tree().create_timer(2.0).timeout
	queue_free()


func knockback():
	if not player:
		return

	var dir = (global_position - player.global_position).normalized()
	dir.y = 0
	velocity += dir * 2.0


func _on_player_detector_body_entered(body):
	if body.name == "MC":
		inRange = true
		player = body
		change_state("chase")

func _on_player_detector_body_exited(body):
	if body == player:
		inRange = false
		player = null
		await get_tree().create_timer(1).timeout
		change_state("patrol")

func _on_hit_scan_body_entered(body):
	if body.name == "MC":
		body.take_damage(10)

func take_damage():
	if current_state == "dead":
		return
	
	body.hurt()
	$CrunchQuick.play()
	hp -= 25.0
	hp = clamp(hp, 0, max_hp)

	# TAMPILKAN HP BAR SAAT DISERANG
	bar.visible = true
	progress_bar.value = hp
	
	var tween = create_tween()
	tween.tween_property(progress_bar, "value", hp, 0.2)


	if hp <= 0:
		enter_dead_state()
		return

	change_state("retreat")
	knockback()
