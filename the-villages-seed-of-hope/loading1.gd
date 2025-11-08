extends Control

var scene_path := "res://main_3.tscn"
var load_progress: Array = [0.0]
var load_status: int = ResourceLoader.THREAD_LOAD_IN_PROGRESS

func _ready():
	# Mulai animasi
	if $AnimationPlayer.has_animation("fade in"):
		$AnimationPlayer.play("fade in")

	# Mulai threaded load scene
	var error = ResourceLoader.load_threaded_request(scene_path)
	if error != OK:
		push_error("Gagal melakukan threaded load: " + str(error))

	# Timer 8 detik sebelum pindah
	await get_tree().create_timer(8.0).timeout

	# Tunggu sampai scene selesai diload
	while load_status != ResourceLoader.THREAD_LOAD_LOADED:
		load_status = ResourceLoader.load_threaded_get_status(scene_path, load_progress)
		await get_tree().process_frame

	# Setelah selesai load, ambil hasilnya dan ganti scene
	var new_scene: PackedScene = ResourceLoader.load_threaded_get(scene_path)
	if new_scene:
		get_tree().change_scene_to_packed(new_scene)
