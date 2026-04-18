extends Node3D

@export var enemy_scene: PackedScene
@export var spawn_count := 3
@export var spawn_radius := 5.0
@export var spawn_height := 0.0
@export var spawn_once := true
@onready var player_detector: Area3D = $PlayerDetector

var has_spawned := false
var spawned_enemies: Array[Node3D] = []

func _ready():
	player_detector.body_entered.connect(_on_player_detector_body_entered)

func spawn_enemies():
	for i in spawn_count:
		var enemy = enemy_scene.instantiate()
		get_tree().current_scene.add_child(enemy)
		
		await get_tree().process_frame 

		var spawn_pos = get_random_spawn_position()
		enemy.global_position = spawn_pos

		spawned_enemies.append(enemy)


func get_random_spawn_position() -> Vector3:
	var angle = randf() * TAU
	var radius = randf_range(1.5, spawn_radius)

	var offset = Vector3(
		cos(angle) * radius,
		spawn_height,
		sin(angle) * radius
	)

	return global_position + offset


func _on_player_detector_body_entered(body: Node3D) -> void:
	if body.name != "MC":
		return

	if spawn_once and has_spawned:
		return

	spawn_enemies()
	has_spawned = true
	await  get_tree().create_timer(1).timeout
	queue_free()
