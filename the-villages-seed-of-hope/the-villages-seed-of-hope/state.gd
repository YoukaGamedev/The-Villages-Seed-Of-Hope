extends Node3D
class_name State

@onready var debug = owner.find_child("debug")
@onready var mc = owner.get_parent().find_child("MC")
@onready var anim = owner.find_child("AnimationPlayer")
@onready var anomali = owner


func _ready():
	set_physics_process(false)
	
func enter():
	set_physics_process(true)
	
func exit():
	set_physics_process(false)
	
func transition():
	pass

func _physics_process(delta):
	transition()
	debug.text = name
