extends Control

var scene_path := "res://menu.tscn"
var load_progress: Array = [0.0]
var load_status: int = ResourceLoader.THREAD_LOAD_IN_PROGRESS

func _ready():
	# Memulai threaded loading
	var error = ResourceLoader.load_threaded_request(scene_path)
	if error != OK:
		push_error("Gagal melakukan threaded load: " + str(error))

func _process(_delta):
	# Update status loading
	load_status = ResourceLoader.load_threaded_get_status(scene_path, load_progress)

	# Update teks progress bar
	if $count and load_progress.size() > 0:
		$count.text = str(int(load_progress[0] * 100)) + "%"

	# Jika selesai load, ganti scene
	if load_status == ResourceLoader.THREAD_LOAD_LOADED:
		var new_scene: PackedScene = ResourceLoader.load_threaded_get(scene_path)
		if new_scene:
			get_tree().change_scene_to_packed(new_scene)
