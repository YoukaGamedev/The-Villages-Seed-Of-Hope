extends Area3D

@onready var mc = $"../MC"
@onready var portal = $"../Portal"
@onready var hud: CanvasLayer = $"../HUD"

var player_in_area = false
var coins = 0

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	
func _process(delta):
	if player_in_area and Input.is_action_just_pressed("interact"):
		collect()

func _on_body_entered(body):
	if body.name == "MC":
		player_in_area = true
		$"../HUD/hint".text = "Tekan E untuk Ambil"
		hud.hintShow()

func _on_body_exited(body):
	if body.name == "MC":
		player_in_area = false
		hud.hintHide()

func collect():
	var tween = create_tween()
	
	tween.tween_property(self, "position", position + Vector3(0, 20, 0), 0.3)
	tween.tween_property(self, "modulate:a", 0.0, 0.3)
	portal._add_coin()
	tween.tween_callback(self.queue_free)
	
