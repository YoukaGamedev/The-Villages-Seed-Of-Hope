extends Node

var target_scene_path: String = ""
var progress := [0.0]
var is_loading := false

func load_scene(scene_path: String):
	if is_loading:
		return
	
	target_scene_path = scene_path
	progress[0] = 0.0
	is_loading = true
	
	ResourceLoader.load_threaded_request(target_scene_path)

func _process(delta):
	if not is_loading:
		return
	
	var status = ResourceLoader.load_threaded_get_status(
		target_scene_path,
		progress
	)
	
	if status == ResourceLoader.THREAD_LOAD_LOADED:
		var packed_scene = ResourceLoader.load_threaded_get(target_scene_path)
		if packed_scene:
			is_loading = false
			get_tree().change_scene_to_packed(packed_scene)
