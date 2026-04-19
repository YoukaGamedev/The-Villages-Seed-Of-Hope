extends Control

@onready var label = $count

func _process(delta):
	if LoadingManager.is_loading:
		var p = LoadingManager.progress[0]
		label.text = str(int(p * 100)) + "%"
