extends Button
var on = false
var blood : float = 1500.00
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.unlocked.has("Blood Drive"):
		mouse_filter = 0
		show()
		if blood > 1500:
			blood = 1500
		if blood <= 0:
			blood = 0
			Global.emit_signal("tick",0.5 * delta * 60)
		$Sprite2D2/Sprite2D.value = blood
		if on:
			$AnimationPlayer.play("car")
			Global.damage_source = "charitable blood donation"
			Global.health -= 0.025 * delta * 60
			blood += 2 * delta * 60
		else:
			Global.health += 0.01 * delta * 60
			$AnimationPlayer.play("RESET")
			blood -= 1 * delta * 60
	else:
		hide()
		mouse_filter = 2


func _on_pressed() -> void:
	if on:
		on = false
	else:
		on = true
