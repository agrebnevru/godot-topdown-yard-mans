extends Node2D

@onready var PlayerSnimSprite = $AnimatedSprite2D

func _ready() -> void:
	PlayerSnimSprite.play("Idle_down")

func _on_btn_play_pressed() -> void:
	SceneManager.switch_to('WORLD')

func _on_btn_exit_pressed() -> void:
	get_tree().quit()

func _input(event):
	if event is InputEventKey:
		if event.is_action_pressed('play'):
			SceneManager.switch_to('WORLD')
		if event.is_action_pressed('close'):
			get_tree().quit()
