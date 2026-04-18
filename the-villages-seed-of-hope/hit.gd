extends Area3D

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node) -> void:
	# Pastikan body punya fungsi take_damage
	if body.is_in_group("Kroco"):
		body.take_damage()
		$"../Punch".play()
	if body.is_in_group("anomali"):
		body.take_damage()
		$"../Punch".play()
