extends Area3D

@onready var inventori = $"."
@export var dialogue : Dialogue
@onready var texture_rect = $"../../inventori/slot/TextureRect"
@onready var rock = $rock

func _on_body_entered(body):
	if body.name == "MC":
		DManager.dialogue = dialogue
		DManager.show_dialogue()
		$Label3D.visible = true
	else:
		$Label3D.visible = false

	

func _input(event):
	if event.is_action_pressed("interact"):
		texture_rect.visible = false
		rock.play()
		await get_tree().create_timer(2). timeout
		queue_free()
