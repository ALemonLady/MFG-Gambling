extends Control

@export var reports : Array[Interview]
var current_report : Interview
var reporting = false
var active = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.unlocked.has("press interviews") and not active:
		active = true
		show()
		report()
	$ProgressBar.value = $Timer.time_left
	if Input.is_action_just_pressed("y") and reporting:
		$AudioStreamPlayer.play()
		$Timer.stop()
		$AnimationPlayer.play("yesno")
		reporting = false
		await get_tree().create_timer(0.5).timeout
		if current_report.answer == "n":
			Global.emit_signal("outrage")
			$AudioStreamPlayer4.play()
		else:
			$AudioStreamPlayer5.play()
		$AnimationPlayer.play("reportertalk")
		$AudioStreamPlayer3.stream = current_report.response_y_audio
		$AudioStreamPlayer3.play()
		$RichTextLabel.text = current_report.response_y
		await get_tree().create_timer(10).timeout
		report()
	if Input.is_action_just_pressed("n") and reporting:
		$AudioStreamPlayer2.play()
		$Timer.stop()
		$AnimationPlayer.play("yesno")
		reporting = false
		await get_tree().create_timer(0.5).timeout
		if current_report.answer == "y":
			Global.emit_signal("outrage")
			$AudioStreamPlayer4.play()
		else:
			$AudioStreamPlayer5.play()
		$AnimationPlayer.play("reportertalk")
		$AudioStreamPlayer3.stream = current_report.response_n_audio
		$AudioStreamPlayer3.play()
		$RichTextLabel.text = current_report.response_n
		await get_tree().create_timer(15).timeout
		report()
func report():
	if not reporting:
		$Timer.start()
		$AnimationPlayer.play("reportertalk")
		current_report = reports[randi_range(0,20)]
		$AudioStreamPlayer3.stream = current_report.text_audio
		$AudioStreamPlayer3.play()
		$RichTextLabel.text = current_report.text
		reporting = true
	


func _on_timer_timeout() -> void:
		$AnimationPlayer.play("yesno")
		$AudioStreamPlayer2.play()
		reporting = false
		await get_tree().create_timer(0.5).timeout
		if current_report.answer == "y":
			Global.emit_signal("outrage")
			$AudioStreamPlayer4.play()
		else:
			$AudioStreamPlayer5.play()
		$AnimationPlayer.play("reportertalk")
		$RichTextLabel.text = current_report.response_n
		$AudioStreamPlayer3.stream = current_report.response_n_audio
		$AudioStreamPlayer3.play()
		await get_tree().create_timer(10).timeout
		report()
