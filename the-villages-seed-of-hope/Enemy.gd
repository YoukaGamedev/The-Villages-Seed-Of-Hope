extends CharacterBody3D

@onready var mc: CharacterBody3D = get_tree().current_scene.find_child("MC")
@onready var nav: NavigationAgent3D = $NavigationAgent3D
@onready var anim: AnimationPlayer = $"babi hutan RIG(idle dan lari)/AnimationPlayer"

@export var speed := 11.5
@export var accel := 6.0
@export var gravity := 18.0

var chasing := false

func _ready():
	nav.max_speed = speed
	#nav.path_desired_distance = 0.4
	#nav.target_desired_distance = 0.6
	#nav.avoidance_enabled = true
	play_anim("Idle")

func _physics_process(delta):
	if !chasing or mc == null:
		stop_movement(delta)
		return

	# === UPDATE TARGET ===
	nav.target_position = mc.global_position
	var next_pos := nav.get_next_path_position()

	var dir := next_pos - global_position
	dir.y = 0

	if dir.length() < 0.1:
		stop_movement(delta)
		return

	dir = dir.normalized()

	# === HORIZONTAL MOVE ===
	var target_vel := dir * speed
	velocity.x = move_toward(velocity.x, target_vel.x, accel * delta)
	velocity.z = move_toward(velocity.z, target_vel.z, accel * delta)

	# === GRAVITY ===
	if not is_on_floor():
		velocity.y -= gravity * delta
	else:
		velocity.y = -1

	# === NAVIGATION AVOIDANCE ===
	nav.set_velocity(velocity)

	move_and_slide()

	# === ROTATION ===
	look_at(
		Vector3(mc.global_position.x, global_position.y, mc.global_position.z),
		Vector3.UP
	)

	play_anim("lari")

# =====================
# HELPER
# =====================
func stop_movement(delta):
	velocity.x = move_toward(velocity.x, 0, accel * delta)
	velocity.z = move_toward(velocity.z, 0, accel * delta)
	if is_on_floor():
		velocity.y = -1
	move_and_slide()
	play_anim("Idle")

func play_anim(name: String):
	if anim.current_animation != name:
		anim.play(name)

# =====================
# AREA SIGNAL
# =====================
func _on_area_3d_body_entered(body):
	if body == mc:
		chasing = true
		play_anim("lari")
		$Label3D.visible = false

func _on_dead_body_entered(body):
	if body == mc:
		await get_tree().create_timer(1.0).timeout
		get_parent()._on_player_died()


func _on_dialogue_2_body_entered(body: Node3D) -> void:
	if body == mc:
		chasing = false
		velocity = Vector3.ZERO
		play_anim("Idle")
