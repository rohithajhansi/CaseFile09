extends Node

var current_scene_path: String = ""

signal scene_change_started(target_scene: String)
signal scene_change(new_scene: String)
signal scene_change_failed(target_scene: String)

func _ready() -> void:
	get_tree().scene_changed.connect(_on_scene_changed)
	print("CASEFILE 09: Scene Manager initialized.")


func change_scene(target_scene: String) -> void:
	if target_scene.is_empty():
		push_error("Scene Manager: No scene path provided.")
		scene_change_failed.emit(target_scene)
		return
	if not ResourceLoader.exists(target_scene):
		push_warning("Scene Manager: Scene path does not exist: %s" % target_scene)
		scene_change_failed.emit(target_scene)
		return
	print("Changing scene to:" + target_scene)
	scene_change_started.emit(target_scene)
	var result = get_tree().change_scene(target_scene)
	if result != OK:
		push_warning("Scene Manager: Failed to change scene to: %s" % target_scene)
		scene_change_failed.emit(target_scene)


func reload_current_scene() -> void:
	var current_scene = get_tree().current_scene
	if current_scene == null:
		push_warning("Scene Manager: No current scene to reload.")
		return
	var scene_path = current_scene.scene_file_path
	if scene_path.is_empty():
		push_warning("Scene Manager: Current scene has no valid path to reload.")
		return
	change_scene(scene_path)




func get_current_scene_path() -> String:
	return current_scene_path
func _on_scene_changed() -> void:
	var current_scene = get_tree().current_scene
	
	if current_scene == null:
		return
		
	current_scene_path = current_scene.scene_file_path
	print("Current scene:" + current_scene_path)
	scene_change.emit(current_scene_path)
