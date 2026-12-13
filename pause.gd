extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
		if Input.is_action_just_pressed("pause") and not Global.health <= 0 and not get_tree().paused:
			get_tree().paused = true
			$AnimationPlayer.play("new_animation")
		elif Input.is_action_just_pressed("pause") and not Global.health <= 0 and get_tree().paused:
			get_tree().paused = false
			$AnimationPlayer.play_backwards("new_animation_2")
