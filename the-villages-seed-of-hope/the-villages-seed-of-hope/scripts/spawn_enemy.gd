extends State

@export var spawn_count := 3
var spawned := false

func enter():
	super.enter()
	anomali.anim.play("idle")
	spawned = false

func transition():
	if spawned:
		get_parent().change_state("Follow")
		return

	var spawner = owner.get_node("EnemySpawner")
	for i in spawn_count:
		spawner.spawn_enemy()

	spawned = true
