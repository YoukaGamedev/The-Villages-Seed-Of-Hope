extends Node3D

@export var enemy_scene: PackedScene
@export var radius := 4.0

func spawn_enemy():
	if enemy_scene == null:
		return

	var enemy = enemy_scene.instantiate()
	get_tree().current_scene.add_child(enemy)

	var offset = Vector3(
		randf_range(-radius, radius),
		2,
		randf_range(-radius, radius)
	)

	enemy.global_position = global_position + offset
