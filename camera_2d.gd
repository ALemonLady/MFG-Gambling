extends Camera2D
var desired_zoom: Vector2 = Vector2.ONE
var _offset = Vector2.ZERO
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	global_position = Vector2(1725,559)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	offset.x = -200/zoom.x + _offset.x
	offset.y = _offset.y 
	zoom.x = lerp(zoom.x,desired_zoom.x,5 * delta)
	zoom.y = lerp(zoom.y,desired_zoom.y,5 * delta)
	if Input.is_action_just_pressed("rclick") and Global.gun_mode == false:
		global_position = get_global_mouse_position()



func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			if desired_zoom.x > 0.75:
				desired_zoom.x -= 0.025
				desired_zoom.y -= 0.025
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			if desired_zoom.x < 5:
				desired_zoom.x += 0.025
				desired_zoom.y += 0.025
	if event is InputEventMagnifyGesture:
		desired_zoom = Vector2(1,1) * clamp(zoom.x * event.factor, 0.75, 5)


func _on_button_pressed() -> void:
	global_position = Vector2(1725,559)
