extends Node2D

@onready var animPlayer = $AnimationPlayer
@onready var animPlayerTakeDamege = $Node2D/TakeDamageAP
@onready var labelTime = $UiLayer/WorldTime
@onready var pauseMenu = $CanvasLayer/PauseMenu
@onready var Enemies = $Enemies

var is_player_in_home_enter_area: bool = false

var daysCount = -1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animPlayer.play('day-night')
	#animPlayer.speed_scale = Global.dayScaleDefault
	animPlayer.speed_scale = Global.dayScaleFast
	
	pauseMenu.visible = false

func _process(delta: float) -> void:
	updateClock()

func _input(event):
	if event is InputEventKey:
		if event.is_action_pressed('toggle_fullscreen'):
			$WindowManager.toggle_fullscreen_mode_runtime()
		if event.keycode == KEY_ESCAPE:
			SceneManager.switch_to('MENU')
		if event.keycode == KEY_F and is_player_in_home_enter_area:
			SceneManager.switch_to('HOME')

func days_plus():
	daysCount += 1

func updateClock():
	var minutesInHour = 60
	var current_time: float = animPlayer.current_animation_position
	var hours: int = floor(current_time / minutesInHour)
	var minutes: int = round(current_time - hours * minutesInHour)
	
	var hoursString = str(hours)
	if hours < 10:
		hoursString = '0' + str(hours)
	
	var minutesString = str(minutes)
	if minutes < 10:
		minutesString = '0' + str(minutes)
	
	labelTime.text = 'Day: ' + str(daysCount) + ', ' + hoursString + ':' + minutesString

func _on_sline_spawn_timer_timeout() -> void:
	sline_spawn()

func sline_spawn() -> void:
	var enemy = EnemiesSpawnManager.get_getspawn_enemy('Slime')
	if enemy:
		enemy.position = Vector2(randf_range(0,300), randf_range(200,600))
		Enemies.add_child(enemy)


func _on_house_enter_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		is_player_in_home_enter_area = true


func _on_house_enter_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		is_player_in_home_enter_area = false
