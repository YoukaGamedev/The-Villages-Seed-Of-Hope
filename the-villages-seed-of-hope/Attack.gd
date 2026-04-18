extends State


func enter():
	super.enter()
	anim.play("memukul")

func deal_damage():
	var dmg = owner.base_damage * owner.damage_multiplier
	owner.mc.take_damage(dmg)

func transition():
	if owner.direction.length() > 5:
		get_parent().change_state("Follow")
