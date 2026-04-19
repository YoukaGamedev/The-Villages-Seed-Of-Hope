extends Area3D

@onready var player = get_tree().current_scene.find_child("MC")
@onready var npc: Node3D = $".."

var canI2 = false

func _on_body_entered(body):
	if player:
		canI2 = true
		player.hintShow()

func _on_body_exited(body):
	if player:
		canI2 = false
		player.hintHide()

func interaction():
	npc.interact()
	print(npc.name + " interacted.")
	

func _input(event):
	if event.is_action_pressed("interact") and canI2:
		interaction()
		player.hintHide()
