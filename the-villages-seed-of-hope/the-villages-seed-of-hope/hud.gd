extends CanvasLayer

@onready var hint: Label = $hint
@onready var hintAnimation: AnimationPlayer = $hint/hint

func _ready() -> void:
	hint.visible = false

func hintShow():
	hint.visible = true
	hintAnimation.play("in")

func hintHide():
	hintAnimation.play("out")
	await hintAnimation.animation_finished
	hint.visible = false
