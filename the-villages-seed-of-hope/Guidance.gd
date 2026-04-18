extends Control

@onready var guidance = $"."
@onready var anim = $AnimationPlayer
@onready var audio = $AudioStreamPlayer
@onready var bs = $"../../bs"
@onready var player = get_tree().current_scene.find_child("MC")

func _on_button_pressed():
	Engine.time_scale = 1
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	anim.play("close")
	audio.play()
	bs.play()
	await anim.animation_finished
	player.unstand()
	queue_free()


func _on_guide_body_entered(body):
	if body.name == "MC":
		guidance.visible = true
		bs.stop()
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		anim.play("open")
		player.stand()
		await anim.animation_finished
		Engine.time_scale = 0
