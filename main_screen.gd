extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.connect("damage",damage)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	get_tree().create_tween().tween_property($CanvasLayer/Healthbar/Healthbar2,"value",Global.health,0.1).set_trans(Tween.TRANS_CIRC)
	$CanvasLayer/Healthbar.value = Global.health
	$CanvasLayer/Healthbar/Heart.value = Global.health
	if Global.unlocked.has("Lungs"):
		$CanvasLayer/AirBar.show()
		Global.air -= Global.air_speed * delta * 50
		if Input.is_action_just_pressed("breathe") and $CanvasLayer/AirBar/Timer.time_left == 0:
			$CanvasLayer/AirBar/Timer.start()
			Global.air += 75
			$CanvasLayer/AirBar/AnimationPlayer.play("breath")

	$CanvasLayer/RichTextLabel.text = "$" + str(format_number(Global.bucks))
	$CanvasLayer/RichTextLabel2.text = str(Global.gun_mode)
	$CanvasLayer/AirBar.value = Global.air
#by njamster on godot forums, thanks njamster!
func format_number(n: int) -> String:
	if n >= 1_000_000_000_000:
		# ran for every number <n> greater or equal to a trillion
		var i:float = snapped(float(n)/1_000_000_000_000, .01)
		return str(i).replace(",", ".") + "B"
	elif n >= 1_000_000:
		# ran for every number <n> smaller than 1 trillion BUT
		# still greater or equal to 1 million
		var i:float = snapped(float(n)/1_000_000, .01)
		return str(i).replace(",", ".") + "M"
	elif n >= 1_000:
		# ran for every number <n> smaller than 1 million BUT
		# still greater or equal to 1 thousand
		var i:float = snapped(float(n)/1_000, .01)
		return str(i).replace(",", ".") + "k"
	else:
		# ran otherwise
		return str(n)



func _on_area_2d_mouse_entered() -> void:
	Global.gun_mode = false


func _on_area_2d_mouse_exited() -> void:
	Global.gun_mode = true

func damage():
	$CanvasLayer/Healthbar/Heart/AnimationPlayer.play("pulse")


func _on_breathe_damage_timeout() -> void:
	if Global.air <= 0:
		Global.emit_signal("damage",10)
