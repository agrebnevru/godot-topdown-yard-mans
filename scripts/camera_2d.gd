extends Camera2D

var zoom_speed = 0.1
var zoom_min = 1.3
var zoom_max = 2.3
var can_zoom = true
var original_pos

func _ready() -> void:
	original_pos = position

func _process(delta: float) -> void:
	if Global.shake_camera:
		shake_camera()

func _input(event: InputEvent) -> void:
	if can_zoom and event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			zoom = (zoom - Vector2(zoom_speed, zoom_speed)).clamp(Vector2(zoom_min,zoom_min), Vector2(zoom_max, zoom_max))
		elif event.button_index == MOUSE_BUTTON_WHEEL_UP:
			zoom = (zoom + Vector2(zoom_speed, zoom_speed)).clamp(Vector2(zoom_min,zoom_min), Vector2(zoom_max, zoom_max))

func shake_camera():
	if !can_zoom:
		return
	
	can_zoom = false
	
	var tween = create_tween()
	var shake_str = 80.0
	var shake_time = 0.01
	
	tween.tween_property(self, 'position', original_pos + Vector2(shake_str, shake_str), shake_time)
	tween.tween_property(self, 'position', original_pos - Vector2(shake_str, shake_str), shake_time)
	tween.tween_property(self, 'position', original_pos, shake_time)
	
	await get_tree().create_timer(0.05).timeout
	
	can_zoom = true
