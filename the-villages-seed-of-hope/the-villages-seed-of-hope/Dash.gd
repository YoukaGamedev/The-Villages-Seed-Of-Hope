extends State

@export var dash_cooldown := 5.0

var can_transition := false
var on_cooldown := false

func enter():
	# Cegah masuk dash saat cooldown
	if on_cooldown:
		get_parent().change_state("Follow")
		return

	super.enter()
	anim.play("charge")

	await dash()

	can_transition = true
	on_cooldown = true
	start_cooldown()

func dash():
	var tween = create_tween()
	tween.tween_property(owner, "position", mc.position, 0.1)
	await tween.finished

func start_cooldown():
	await get_tree().create_timer(dash_cooldown).timeout
	on_cooldown = false

func transition():
	if can_transition:
		can_transition = false
		get_parent().change_state("Follow")
