extends Node3D

@onready var player = get_tree().current_scene.find_child("MC")
@onready var look: Node3D = $"NPC 1/Armature/Skeleton3D/HeadIk/Look"
@onready var head_ik: SkeletonIK3D = $"NPC 1/Armature/Skeleton3D/HeadIk"

@export var dialogue : Dialogue

func interact():
	DManager.dialogue = dialogue
	DManager.show_dialogue()
	lookAtPlayer()

func lookAtPlayer():
	head_ik.start()
	head_ik.influence = 1
	look.rotation = player.global_rotation
