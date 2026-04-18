extends State

func enter():
	super.enter()
	owner.set_physics_process(true)
	anim.play("Walk")

func exit():
	super.exit()
	owner.set_physics_process(false)


func transition():
	var distance = owner.direction.length()
	var speed: float = owner.base_speed * owner.speed_multiplier
	owner.velocity = owner.direction.normalized() * speed
	
	if distance < 5:
		get_parent().change_state("Attack")

func _on_player_d_body_entered(body: Node3D) -> void:
	if body.name == "MC":
		get_parent().change_state("Dash")

#func _on_player_d_body_exited(body: Node3D) -> void:
	#if body.name == "MC":
		#get_parent().change_state("Pull")
