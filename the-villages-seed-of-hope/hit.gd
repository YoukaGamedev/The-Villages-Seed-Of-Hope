extends Area3D

func _on_body_entered(anomali):
	anomali.take_damage()
