extends CharacterBody2D

signal died(enemy_type_name)

@onready var anim = $AnimatedSprite2D
@onready var animPlayer = $EnemyAnimationPlayer
@onready var hpBar = $HpBar
@onready var TakeDamageAP = $Node2D/TakeDamageAP
@onready var DamageValue = $Node2D/DamageValue
@onready var hitTimer: Timer = $HitTimer

const NAME: String = 'Slime'

var death = false

var health = 100
var speed = 50
var damage = 10
var direction = Vector2.ZERO
var can_move = true
var player = null
var distance_to_player = null
const STOP_DISTANCE = 15
var player_in = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hpBar.visible = false
	DamageValue.visible = false
	DamageValue.self_modulate = 'ff7a7a00'

func _physics_process(delta: float) -> void:
	hpBar.value = health
	
	if hpBar.visible == false and health < 100:
		hpBar.visible = true
	
	if health <= 0:
		death = true
		die()
		return
		
	if death:
		animPlayer.stop()
	
	if !can_move:
		return
	
	if player:
		# 1. Вычисляем общее направление к игроку
		direction = (player.position - position)
		distance_to_player = direction.length() # Получаем текущую дистанцию до игрока
		
		if distance_to_player > STOP_DISTANCE:
			# Если расстояние больше минимального, продолжаем движение к игроку
			velocity = direction.normalized() * speed
			animPlayer.play('Walk')
			anim.flip_h = direction.x < 0
		else:
			# Если достаточно близко, останавливаемся
			velocity = Vector2.ZERO
			animPlayer.play('Idle')
	else:
		velocity = Vector2.ZERO
		animPlayer.play('Idle')
		
	move_and_slide()

func take_damage(damage: int):
	print('[enemy.gd] take_damage(): damage = ', damage)
	health -= damage
	print('[enemy.gd] take_damage(): health = ', health)
	TakeDamageAP.play('take_damage')
	DamageValue.visible = true

func die():
	can_move = false
	health = 0
	hpBar.visible = false
	shaking_off()
	animPlayer.play('Die')
	await animPlayer.animation_finished
	emit_signal("died", NAME)
	queue_free()

func _on_detector_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player = body
		if hpBar.visible == false:
			hpBar.visible = true

func _on_detector_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player = null
		if hpBar.visible == true and health == 100:
			hpBar.visible = false

func _on_hit_box_body_entered(body: Node2D) -> void:
	# print('Enemy -> body entered, name: ', body.name)
	if body.name == "Player":
		body.take_damage(damage)

func _on_attack_zone_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_in = true
		attack()

func _on_attack_zone_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_in = false

func attack():
	while player_in:
		velocity = Vector2.ZERO
		can_move = false
		animPlayer.play('Attack')
		await animPlayer.animation_finished
	can_move = true

func shaking_on():
	Global.shake_camera = true

func shaking_off():
	Global.shake_camera = false
