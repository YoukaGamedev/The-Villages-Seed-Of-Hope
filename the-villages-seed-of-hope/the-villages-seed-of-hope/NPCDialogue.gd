extends CharacterBody3D

@export var dialogue : Dialogue

func interact():
	DManager.dialogue = dialogue
	DManager.show_dialogue()
	
