extends CharacterBody3D
signal boss_defeated

@onready var mc = $"../MC"
@onready var progress_bar = $UI/ProgressBar
@onready var boss_s = $UI/bossS
@onready var anim = $"anomali (idle, jalan sedikit cepat, memukul) ke dua/AnimationPlayer"
@onready var wall = $"../wall/CollisionShape3D"
@onready var audi = $AudioStreamPlayer3D2
@onready var fsm: Node3D = $FSM
# === DOMAIN NODE (dipakai state) ===
@onready var belt: OmniLight3D = $"anomali (idle, jalan sedikit cepat, memukul) ke dua/Armature/Skeleton3D/Cube_002/Belt"
@onready var heart: OmniLight3D = $"anomali (idle, jalan sedikit cepat, memukul) ke dua/Armature/Skeleton3D/Cube_003/Heart"
@onready var head: OmniLight3D = $"anomali (idle, jalan sedikit cepat, memukul) ke dua/Armature/Skeleton3D/Cube_003/Head"
@onready var directional_light: DirectionalLight3D = $"../DirectionalLight3D"
@onready var world_env: WorldEnvironment = $"../WorldEnvironment"

# === DATA ===
var origin_position: Vector3
var domain_active := false
var phase_75 := false
var mc_chase := false
var direction : Vector3
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")
var ori_dir_energy: float
var ori_ambient_energy: float
var domain_tween: Tween
var base_damage := 4
var damage_multiplier := 1.0
var base_speed := 4.0
var speed_multiplier := 1.0
# === HEALTH ===
var health := 100:
	set(value):
		health = value

		# Progress bar smooth
		if progress_bar.value > value:
			var tween = create_tween()
			tween.tween_property(progress_bar, "value", value, 0.2)

		if value <= 0:
			die()

func _ready():
	origin_position = global_position
	progress_bar.max_value = health
	progress_bar.value = health

	# Boss tidak bergerak sendiri
	set_physics_process(false)

func _process(_delta):
	if mc_chase:
		direction = mc.position - position
		look_at(Vector3(mc.global_position.x, global_position.y, mc.global_position.z), Vector3.UP)

func _physics_process(delta):
	if not is_on_floor():
		velocity.y -= gravity * delta
	velocity = direction.normalized() * 4
	move_and_collide(velocity * delta)
 
# =========================
# PLAYER DETECTION
# =========================
func _on_player_d_body_entered(body):
	if body.name == "MC":
		mc = body
		mc_chase = true
		audi.play()

func _on_player_d_body_exited(body):
	if body.name == "MC":
		mc = null
		mc_chase = false

# =========================
# DAMAGE
# =========================
func take_damage():
	health -= 4
	var max_hp = progress_bar.max_value

	# Phase 75%
	if health <= max_hp * 0.75 and not phase_75:
		phase_75 = true
		fsm.change_state("SpawnEnemy")

	# Domain Expansion
	if health <= max_hp * 0.4 and not domain_active:
		domain_active = true
		fsm.change_state("DomainExpansion")

# =========================
# DOMAIN CONTROL (dipanggil State)
# =========================
func start_domain():
	# Simpan kondisi awal (sekali saja)
	ori_dir_energy = directional_light.light_energy
	ori_ambient_energy = world_env.environment.tonemap_exposure

	if domain_tween:
		domain_tween.kill()

	domain_tween = create_tween()
	domain_tween.set_trans(Tween.TRANS_SINE)
	domain_tween.set_ease(Tween.EASE_IN_OUT)

	# Gelapkan dunia secara smooth
	domain_tween.tween_property(
		directional_light,
		"light_energy",
		0.00,
		2.0
	)

	domain_tween.parallel().tween_property(
		world_env.environment,
		"tonemap_exposure",
		0.10,
		2.0
	)
	
	$"../platform2/Circle2".visible = true
	
	# Nyalakan omni light
	belt.visible = true
	heart.visible = true
	head.visible = true

	belt.light_energy = 0
	heart.light_energy = 0
	head.light_energy = 0

	domain_tween.parallel().tween_property(belt, "light_energy", 2.5, 1.5)
	domain_tween.parallel().tween_property(heart, "light_energy", 2.5, 1.5)
	domain_tween.parallel().tween_property(head, "light_energy", 2.5, 1.5)


func end_domain():
	if domain_tween:
		domain_tween.kill()

	domain_tween = create_tween()
	domain_tween.set_trans(Tween.TRANS_SINE)
	domain_tween.set_ease(Tween.EASE_IN_OUT)

	# Kembalikan cahaya dunia
	domain_tween.tween_property(
		directional_light,
		"light_energy",
		ori_dir_energy,
		1.5
	)

	domain_tween.parallel().tween_property(
		world_env.environment,
		"tonemap_exposure",
		ori_ambient_energy,
		1.0
	)
	
	$"../platform2/Circle2".visible = false
	
	# Matikan omni light perlahan
	domain_tween.parallel().tween_property(belt, "light_energy", 0.0, 1.0)
	domain_tween.parallel().tween_property(heart, "light_energy", 0.0, 1.0)
	domain_tween.parallel().tween_property(head, "light_energy", 0.0, 1.0)

	domain_tween.finished.connect(func():
		belt.visible = false
		heart.visible = false
		head.visible = false
	)


# =========================
# DEATH
# =========================
func die():
	end_domain()

	progress_bar.visible = false
	boss_s.visible = true
	$"../trr".playing = false
	$"../bs".play()

	fsm.change_state("Death")

	await get_tree().create_timer(3).timeout
	emit_signal("boss_defeated")
	queue_free()
