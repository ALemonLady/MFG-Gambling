extends Node2D
var randomStrength: float = 25.0 
#this is shake fade btw
var lowtaperfade: float = 10
var rng = RandomNumberGenerator.new()
var shake_strength: float = 0.0
const POPUP_AD = preload("uid://b71oc848iyf2f")
const IRS = preload("uid://bqr0a2pvkiu2d")
const BOMB = preload("res://bomb.tscn")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.connect("damage",damage)
	Global.connect("master_shake",applyshake)
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$CanvasLayer/Healthbar.max_value = Global.max_health
	$CanvasLayer/Healthbar/Heart.max_value = Global.max_health
	$CanvasLayer/Healthbar/Healthbar2.max_value = Global.max_health
	if Global.unlocked.has("Stomach"):
		Global.hunger = $HungerTimer.time_left
		
	if $TaxesTimer.is_stopped() and Global.unlocked.has("Tax the Poor"):
		$TaxesTimer.start()
	if $HungerTimer.is_stopped() and Global.unlocked.has("Stomach") and not $CanvasLayer/AirBar2.visible:
		$HungerTimer.start()
	if Global.health <= 0:
		$CanvasLayer/Sprite2D2/AudioStreamPlayer.stop()
		$CanvasLayer2/AnimationPlayer.play("death")
		$CanvasLayer2/Node2D/Sprite2D.global_position = Global.player_pos * 0.3
		get_tree().paused = true
		await $CanvasLayer2/AnimationPlayer.animation_finished
	else:
		get_tree().create_tween().tween_property($CanvasLayer/Healthbar/Healthbar2,"value",Global.health,0.1).set_trans(Tween.TRANS_CIRC)
	if lowtaperfade > 0:
		shake_strength = lerpf(shake_strength,0,lowtaperfade * delta)
		
		$Camera2D._offset = randomOffset()
		$CanvasLayer.offset  = randomOffset()
	$CanvasLayer/Healthbar.value = Global.health
	$CanvasLayer/Healthbar/Heart.value = Global.hunger
	if Global.unlocked.has("Lungs"):
		$CanvasLayer/AirBar.show()
		Global.air -= Global.air_speed * delta * 50
		if Global.unlocked.has("Air Pollution") and Global.air > 95:
			Global.health -= 0.1 * delta * 60
			$CanvasLayer/AirBar/AirBar2.show()
			Global.damage_source = "Air Pollution"
		if Input.is_action_just_pressed("breathe") and $CanvasLayer/AirBar/Timer.time_left == 0:
			$CanvasLayer/AirBar/Timer.start()
			Global.air += 50
			$CanvasLayer/AirBar/AnimationPlayer.play("breath")
	if Global.unlocked.has("Stomach"):
		$CanvasLayer/AirBar2.show()
	$CanvasLayer/RichTextLabel.text = "$" + str(format_number(Global.bucks))
	$CanvasLayer/RichTextLabel2.text = str(Global.gun_mode)
	$CanvasLayer/AirBar.value = Global.air
	$CanvasLayer/AirBar2.value = $HungerTimer.time_left
#by njamster on godot forums, thanks njamster!
func format_number(n: int) -> String:
	if n >= 1_000_000_000:
		# ran for every number <n> greater or equal to a trillion
		var i:float = snapped(float(n)/1_000_000_000, .01)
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
		Global.damage_source = "Forgetting How to breathe"
		Global.emit_signal("damage",10)

func randomOffset() -> Vector2:
	return Vector2(rng.randf_range(-shake_strength, shake_strength),rng.randf_range(-shake_strength, shake_strength))
func applyshake(shake,fade):
	randomStrength = shake
	lowtaperfade = fade
	shake_strength = randomStrength


func _on_popuptimer_timeout() -> void:
	if Global.unlocked.has("Advertising"):
		var pop = POPUP_AD.instantiate()
		pop.global_position = Vector2(randi_range(0,2000),randi_range(0,2100))
		get_tree().current_scene.get_node("CanvasLayer/Everything").add_child(pop)
		$Popuptimer.wait_time = Global.popupspeed


func _on_taxes_timer_timeout() -> void:
	Global.emit_signal("civiltaxes")
	Global.bucks += Global.money_per_second * 60




func _on_tax_fraud_timer_timeout() -> void:
	if Global.unlocked.has("Tax Fraud"):
		var pop = IRS.instantiate()
		pop.recentbody = $CanvasLayer/Everything/player
		pop.global_position = Vector2(randi_range(0,1200),randi_range(0,2100))
		get_tree().current_scene.get_node("CanvasLayer/Everything").add_child(pop)
		$Popuptimer.wait_time = Global.popupspeed


func _on_bomb_timeout() -> void:
	if Global.unlocked.has("Declare War"):
		var dud = BOMB.instantiate()
		dud.global_position = Vector2(randi_range(0,1200),randi_range(0,2100))
		get_tree().current_scene.get_node("CanvasLayer").add_child(dud)
