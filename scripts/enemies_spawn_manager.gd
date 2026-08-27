extends Node

# Сцены с врагами
var enemy_scenes: Dictionary = {
	"Slime": preload("res://scenes/enemy.tscn"),
}

# Предопределенные максимальные лимиты для каждого типа врага
var max_limits: Dictionary = {
	"Slime": 3,
	"Goblin": 3,
}

# Текущее количество активных врагов каждого типа
var current_counts: Dictionary = {
	"Slime": 0,
	"Goblin": 0,
}

func get_getspawn_enemy(enemy_type: String):
	#print("[try_spawn_enemy] enemy_type = ", enemy_type)
	#print("CurrCount: ", current_counts[enemy_type])
	#print("Limit: ", max_limits[enemy_type])
	if current_counts[enemy_type] < max_limits[enemy_type] and enemy_type in enemy_scenes:
		#print("Spawn start")
		var new_enemy = enemy_scenes[enemy_type].instantiate()

		# Добавьте врага в сцену (и к узлу Enemies, как мы обсуждали ранее)
		current_counts[enemy_type] += 1

		# Подключите сигнал смерти, чтобы уменьшить счетчик позже
		if new_enemy.has_signal("died"):
			new_enemy.died.connect(_on_enemy_died)
		
		#print('return enemy')
		return new_enemy
	
	#print('return null')
	return null

func _on_enemy_died(enemy_type: String):
	if current_counts.has(enemy_type):
		current_counts[enemy_type] -= 1
		print("Убит враг типа ", enemy_type)
		print("Осталось: ", current_counts[enemy_type])

func get_current_counts_values() -> String:
	var result: String = 'Enemies: '
	for enemy_type in current_counts:
		result += str(enemy_type) + ' ' + str(current_counts[enemy_type]) + ' '
	return result
