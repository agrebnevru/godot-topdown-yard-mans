extends Node

# Определяем режимы окна
enum WindowModeEnum { WINDOWED, FULLSCREEN, BORDERLESS }

# @export позволяет выбрать режим по умолчанию в инспекторе
@export var desired_window_mode: WindowModeEnum = WindowModeEnum.FULLSCREEN 

# Функция для установки режима экрана
func set_window_mode():
	match desired_window_mode:
		WindowModeEnum.WINDOWED: 
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
			DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_BORDERLESS, false)
		WindowModeEnum.FULLSCREEN: 
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		WindowModeEnum.BORDERLESS: 
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
			DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_BORDERLESS, true)
			DisplayServer.window_set_size(DisplayServer.screen_get_size())

# Функция для переключения режима во время игры (например, по F11)
func toggle_fullscreen_mode_runtime():
	var current_mode = DisplayServer.window_get_mode()
	if current_mode == DisplayServer.WINDOW_MODE_FULLSCREEN:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)

func _ready():
	# Устанавливаем режим при загрузке менеджера
	set_window_mode()
