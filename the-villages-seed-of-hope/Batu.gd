extends Area3D

@onready var inventori = $"../../HUD/inventori"
@export var dialogue : Dialogue
@onready var texture_rect = $"../../inventori/slot/TextureRect"
@onready var rock = $rock

func _on_body_entered(body):
	if body.name == "MC":
		DManager.dialogue = dialogue
		DManager.show_dialogue()
		$"../../HUD/hint".text = "Tekan E untuk hancurkan batu"
		$"../../HUD".hintShow()


func _input(event):
	if event.is_action_pressed("interact"):
		inventori.use_pacul()
		rock.play()
		await get_tree().create_timer(1). timeout
		$"../../HUD".hintHide()
		queue_free()


func _on_body_exited(body: Node3D) -> void:
	if body.name == "MC":
		$"../../HUD".hintHide()
