extends State

@export var pull_force := 10.0
@export var stop_distance := 5.0

func enter():
	super.enter()
	anim.play("idle")

func transition():
	if owner.mc == null:
		return
	
	# Hitung arah dari player ke boss
	var dir = owner.global_position - owner.mc.global_position
	var dist = dir.length()
	
	# Jika sudah dekat, ganti ke state Attack
	if dist <= stop_distance:
		get_parent().change_state("Attack")
		return
	
	# Normalisasi arah (dari player ke boss)
	dir = dir.normalized()
	
	# Tarik player ke arah boss
	owner.mc.velocity = Vector3(dir.x * pull_force, owner.mc.velocity.y, dir.z * pull_force)

func _on_outof_zone_body_exited(body: Node3D) -> void:
	if body.name == "MC":
		owner.fsm.change_state("Pull")
