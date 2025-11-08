extends State


func enter():
	super.enter()
	anim.play("memukul")
	

func transition():
	if owner.direction.length() > 5:
		get_parent().change_state("Follow")
