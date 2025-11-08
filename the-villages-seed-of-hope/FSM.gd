extends Node3D

var currentS: State
var previousS: State


func _ready():
	currentS = get_child(0) as State
	previousS = currentS
	currentS.enter()

func change_state(state):
	currentS = find_child(state) as State
	currentS.enter()
	
	previousS.exit()
	previousS = currentS
