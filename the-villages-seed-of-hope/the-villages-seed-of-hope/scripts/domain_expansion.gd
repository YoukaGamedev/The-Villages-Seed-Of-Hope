extends State

@export var damage_multiplier := 1.8
@export var speed_multiplier := 1.4

var activated := false

func enter():
	super.enter()
	anim.play("idle")

	# Aktifkan domain (visual)
	anomali.start_domain()
	activated = true

	# BUFF BOSS
	owner.damage_multiplier = damage_multiplier
	owner.speed_multiplier = speed_multiplier


func transition():
	if activated:
		get_parent().change_state("Follow")
