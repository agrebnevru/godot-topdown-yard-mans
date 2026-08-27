extends Node

var dayDuration = 1440
var dayScaleDefault = 1.0 # 1440 sec in 24 hours / 60 sec in hour
var dayScaleFast = 60.0 # 120 sec in 24 hours / 5 sec in hour

var player_health = 100

var shake_camera = false

var end = false

var show_pause_menu = false
func toggle_pause(tree: SceneTree) -> void:
	print('[global.gd] toggle_pause')
	var new_pause_state = !tree.paused
	print('new_pause_state: ', new_pause_state)
	show_pause_menu = new_pause_state
	tree.paused = new_pause_state
