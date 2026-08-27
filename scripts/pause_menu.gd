extends Node2D

func _ready() -> void:
	visible = false

func _process(delta: float) -> void:
	visible = Global.show_pause_menu

func _input(event):
	if event is InputEventKey:
		if event.is_action_pressed('escape'):
			visible = !visible

func _on_btn_resume_pressed() -> void:
	Global.toggle_pause(get_tree())

func _on_btn_to_main_menu_pressed() -> void:
	SceneManager.switch_to('MAIN_MENU')
	Global.show_pause_menu = false

func _on_btn_exit_pressed() -> void:
	get_tree().quit()
