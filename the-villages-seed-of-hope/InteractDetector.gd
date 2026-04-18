extends Area3D

@onready var player = get_tree().current_scene.find_child("MC")
@onready var sepuh: CharacterBody3D = $".."
@onready var hud: CanvasLayer = $"../../../HUD"

var canI = false

func _on_body_entered(body):
	if body == player:
		hud.hintShow()
		canI = true

func _on_body_exited(body):
	if body == player:
		hud.hintHide()
		canI = false

func interaction():
	sepuh.interact()
	print(sepuh.name + " interacted.")

func _input(event):
	if event.is_action_pressed("interact") and canI:
		interaction()
		player.useCone()
		$"../../../HUD/inventori".usePaculPotion()
		player.log_debug("Ngobrol sama NPC")
