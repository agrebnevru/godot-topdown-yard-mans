extends Node

const SCENES = {
	"MAIN_MENU": "res://scenes/main_menu.tscn",
	"WORLD": "res://scenes/world.tscn",
	"HOME": "res://scenes/home.tscn",
}

func switch_to(scene_key: String):
	scene_key = scene_key.to_upper()
	print('[scene_manager] switch_to, scene_key: ', scene_key)
	var path = SCENES.get(scene_key)
	if path:
		print('[scene_manager] change_scene_to_file')
		if get_tree().paused:
			get_tree().paused = false
		get_tree().change_scene_to_file(path)
