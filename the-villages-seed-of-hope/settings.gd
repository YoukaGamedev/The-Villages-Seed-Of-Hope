extends Control


@onready var settings = $"."
@onready var audio = $AudioStreamPlayer


func _on_volume_value_changed(value):
	AudioServer.set_bus_volume_db(0,value/6)


func _on_mute_toggled(toggled_on):
	audio.play()
	AudioServer.set_bus_mute(0,toggled_on)


func _on_back_pressed():
	audio.play()
	await audio.finished
	settings.visible = false
