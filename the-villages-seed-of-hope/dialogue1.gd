extends Area3D

@export var dialogue : Dialogue

func _on_body_entered(body):
	if body.name == "MC":
		DManager.dialogue = dialogue
		DManager.show_dialogue()
		$"../inventori/slot2/TextureRect".visible = false
		$"../MC/potion".visible = true
		$"../ption".play()
		await queue_free()
