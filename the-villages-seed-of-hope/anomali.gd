extends CharacterBody3D
signal boss_defeated

@onready var mc = $"../MC"
@onready var body = $Body
@onready var progress_bar = $UI/ProgressBar
@onready var boss_s = $UI/bossS
@onready var anim = $"anomali (idle, jalan sedikit cepat, memukul) ke dua/AnimationPlayer"
@onready var wall = $"../wall/CollisionShape3D"
@onready var audi = $PlayerD/AudioStreamPlayer3D

var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

var mc_chase = false
var direction : Vector3
var health = 100:
	set(value):
		health = value
		# Animasi progres bar untuk darah berkurang
		if progress_bar.value > value:
			var tween = create_tween()
			tween.tween_property(progress_bar, "value", value, 0.2)  # Haluskan progres bar
		if value <= 0:
			progress_bar.visible = false
			boss_s.visible = true
			$"../trr".playing = false
			$"../bs".play()
			find_child("FSM").change_state("Death")
			await get_tree().create_timer(3).timeout
			emit_signal("boss_defeated")
			queue_free()

func _ready():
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

func _on_player_d_body_exited(body):
	mc = null
	mc_chase = false

func _on_player_d_body_entered(body):
	mc = body
	mc_chase = true
	audi.play()

# Fungsi untuk menangani damage dan efek terpental
func take_damage():
	health -= 4
	anim.play("hitting")
	var knockback_direction = (position - mc.position).normalized()  # Menghitung arah terpental
	var knockback_force = 3.0  # Tentukan seberapa kuat terpental

	# Gunakan tween untuk posisi yang lebih smooth
	var tween = create_tween()

	# Pindahkan boss menggunakan tween secara halus
	# Menambahkan properti yang benar untuk Godot 4.3
	tween.tween_property(self, "position", position + knockback_direction * knockback_force, 0.2)  # Hanya 4 argumen

	# Menambahkan sedikit delay sebelum menerima damage lagi (untuk menambahkan efek lebih halus)
	await get_tree().create_timer(0.2).timeout  # Tunggu beberapa detik sebelum menerima damage lagi
