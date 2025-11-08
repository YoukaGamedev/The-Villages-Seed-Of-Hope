extends Control

@onready var guidance = $"."
@onready var anim = $AnimationPlayer
@onready var audio = $AudioStreamPlayer
@onready var bs = $"../bs"



func _on_button_pressed():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	anim.play("close")
	audio.play()
	await anim.animation_finished
	queue_free()
	

func _on_guide_body_entered(body):
	if body.name == "MC":
		guidance.visible = true
		bs.autoplay = false
		#await get_tree().create_timer(0.1). timeout
		anim.play("open")
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
