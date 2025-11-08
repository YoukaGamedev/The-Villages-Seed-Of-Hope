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
	
	if distance < 5:
		get_parent().change_state("Attack")
	elif distance > 17:
		get_parent().change_state("Dash")
