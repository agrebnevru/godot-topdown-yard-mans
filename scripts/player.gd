extends CharacterBody2D

enum {
	UP,
	RIGHT,
	DOWN,
	LEFT,
}

@onready var anim = $AnimatedSprite2D
@onready var animPlayer = $PlayerAnimationPlayer
@onready var animLartenOnOff = $Larten/LartenOnOffAp

@onready var PlayerHpBar = $CanvasLayer/PlayerHpBar
@onready var PlayerStaminaBar = $CanvasLayer/StaminaBar

@onready var Values = $CanvasLayer/Values
@onready var SpeedValues = $CanvasLayer/Values/SpeedValue
@onready var StaminaValues = $CanvasLayer/Values/StaminaValue
@onready var HpValues = $CanvasLayer/Values/HpValue
@onready var EnemyCountValue = $CanvasLayer/Values/EnemyCountValue

@onready var RegenDelayTimer = $Regen/RegenDelayTimer
@onready var RegenIntervalTimer = $Regen/RegenIntervalTimer
@onready var RegenLabel = $RegenHealth

var death = false

var health = Global.player_health
var health_amount = 1
var health_max = 100
var health_is_healing = false

var speed = 100

var fight = false
var base_damage = 20
var crit_percent = 200 # 200% = x2
var crit_chance = 0.25

var stamina = 100
var stamina_min = 0
var stamina_max = 100
var stamina_minus = 30
var stamina_regen = 10

var direction = Vector2.ZERO
var can_move = true
var idle_dir = DOWN

var lartenOn = false
var lartenCanSwitch = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Values.visible = false

func _process(delta: float) -> void:
	updatePlayerHpBar()
	updatePlayerStaminaBar()
	updatePlayerValues()

# функция которая на каждом кадре (т.е. 60 раз в секунду) считывает ваши действия
func _physics_process(delta: float) -> void:
	health = Global.player_health
	
	if health <= 0:
		death = true
		die()
		return
	
	if !can_move:
		return
	
	run(delta)
	
	if Input.is_action_pressed('larten_on_off'):
		larten_on_off()
	
	if Input.is_action_pressed('attack'):
		can_move = false
		fight = true
	
	direction = Vector2.ZERO
	if can_move:
		if Input.is_action_pressed('ui_up') or Input.is_action_pressed('own_up'):
			direction.y -= 1
		if Input.is_action_pressed('ui_down') or Input.is_action_pressed('own_down'):
			direction.y += 1
		if Input.is_action_pressed('ui_left') or Input.is_action_pressed('own_left'):
			direction.x -= 1
		if Input.is_action_pressed('ui_right') or Input.is_action_pressed('own_right'):
			direction.x += 1
	
	# Нормализация вектора для сохранения постоянной скорости по диагонали
	direction = direction.normalized()
	
	# Применение скорости
	velocity = direction * speed
	
	# Обновление анимации и состояния
	update_animation_and_direction()
	
	move_and_slide()

func _input(event):
	if event is InputEventKey:
		if event.is_action_pressed('show_values'):
			values_on_off()

func calc_damage() -> int:
	# Если случайное число меньше шанса крита, используем крит. множитель, иначе - базовый урон.
	var final_damage = base_damage * (crit_percent / 100.0 if randf() < crit_chance else 1.0)
	return final_damage

func run(delta: float) -> void:
	if Input.is_action_pressed('run') and stamina > 1:
		speed = 200
		if stamina > 0:
			stamina -= stamina_minus * delta
	else:
		speed = 100
		if stamina < 100:
			stamina += stamina_regen * delta
	
	stamina = min(max(stamina, stamina_min), stamina_max)

func healing() -> void:
	if health_is_healing:
		return
	
	health_is_healing = true

# Новая функция для обработки анимаций и idle_dir на основе вектора direction
func update_animation_and_direction() -> void:
	if fight:
		match idle_dir:
			UP:
				animPlayer.play('Attack_up')
			RIGHT:
				anim.flip_h = false
				animPlayer.play("Attack_right")
			DOWN:
				animPlayer.play('Attack_down')
			LEFT:
				anim.flip_h = true
				animPlayer.play("Attack_left")
		
		await animPlayer.animation_finished
		can_move = true
		fight = false
		return
	
	if direction.length() > 0:
		# Логика анимации при движении
		if abs(direction.x) > abs(direction.y):
			# Движение в основном по горизонтали
			if direction.x > 0:
				idle_dir = RIGHT
				anim.flip_h = false
			else:
				idle_dir = LEFT
				anim.flip_h = true
			anim.play('Front') # Ваша анимация для ходьбы вбок/вперед
		else:
			# Движение в основном по вертикали
			if direction.y < 0:
				idle_dir = UP
				anim.play('Up')
			else:
				idle_dir = DOWN
				anim.play('Down')
	else:
		# Логика простоя (idle)
		idle()

func idle() -> void:
	match idle_dir:
		UP:
			anim.play('Idle_up')
		RIGHT:
			anim.flip_h = false
			anim.play("Idle_front")
		DOWN:
			anim.play('Idle_down')
		LEFT:
			anim.flip_h = true
			anim.play("Idle_front")

func attack() -> void:
	can_move = false

func _on_hit_box_body_entered(body: Node2D) -> void:
	# print('[player.gd] _on_hit_box_body_entered(): name = ', body.name)
	if body.name == "Enemy":
		body.take_damage(calc_damage())

func larten_on_off() -> void:
	if false == lartenCanSwitch:
		return
	
	lartenCanSwitch = false
	if false == lartenOn:
		animLartenOnOff.play("on")
		lartenOn = true
	else:
		animLartenOnOff.play("off")
		lartenOn = false
	await animLartenOnOff.animation_finished
	lartenCanSwitch = true

func values_on_off() -> void:
	Values.visible = !Values.visible

func die() -> void:
	can_move = false
	Global.player_health = 0
	animPlayer.play('Die')
	await animPlayer.animation_finished
	Global.end = true
	self.queue_free()

func updatePlayerHpBar() -> void:
	PlayerHpBar.value = Global.player_health

func updatePlayerStaminaBar() -> void:
	PlayerStaminaBar.value = stamina

func updatePlayerValues() -> void:
	SpeedValues.text = 'Speed: ' + str(speed)
	StaminaValues.text = str(snapped(stamina, 0.01))
	HpValues.text = str(Global.player_health)
	EnemyCountValue.text = EnemiesSpawnManager.get_current_counts_values()

func take_damage(damage: int):
	print('[player.gd] take_damage(): damage = ', damage)
	Global.player_health -= damage
	print('[player.gd] take_damage(): health = ', Global.player_health)
	
	RegenIntervalTimer.stop()
	RegenDelayTimer.start()

func _on_regen_delay_timer_timeout() -> void:
	if health < health_max:
		RegenIntervalTimer.start()

func _on_regen_interval_timer_timeout() -> void:
	if health < health_max:
		RegenLabel.text = '+' + str(health_amount)
		RegenLabel.visible = true
		health_is_healing = true
		Global.player_health += health_amount
		Global.player_health = min(Global.player_health, health_max)
		animPlayer.play('health_plus')
	else:
		RegenLabel.visible = false
		RegenIntervalTimer.stop()
		health_is_healing = false
		animPlayer.stop()


func _on_btn_pause_menu_pressed() -> void:
	Global.toggle_pause(get_tree())
