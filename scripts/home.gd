extends Node2D

@onready var player = $Player
@onready var doorExit = $HomeExit

var is_player_in_exit_area: bool = false

func _input(event):
	if event is InputEventKey:
		if event.keycode == KEY_F and is_player_in_exit_area:
			SceneManager.switch_to('WORLD')


func _on_home_exit_body_entered(body: Node2D) -> void:
	if body.name == "Player": 
		is_player_in_exit_area = true


func _on_home_exit_body_exited(body: Node2D) -> void:
	if body.name == "Player": 
		is_player_in_exit_area = false
