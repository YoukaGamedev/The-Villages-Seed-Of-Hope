extends State


var canT : bool = false


func enter():
	super.enter()
	anim.play("charge")
	await dash()
	canT = true

func dash():
	var tween = create_tween()
	tween.tween_property(owner, "position", mc.position, 0.1)
	await tween.finished
	

func transition():
	if canT:
		canT = false
		
		get_parent().change_state("Follow")
