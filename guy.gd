extends CharacterBody2D
var walking = false
var dead = false
@export var speed = 100
var grabbed =false
var grabbedparent = null
var mousegrabbed = false
var mouseentered = false
var wallcolliding
var prevposition: Vector2
var _name
var spawned = false
var health = 100
var iframes = false
const BULLET = preload("res://bullet.tscn")
const FROG = preload("uid://b306echt0oabc")
const IRS = preload("uid://bqr0a2pvkiu2d")
var air : float = 100.0
var pissed = false
@export var recentbody : Node
@export var knockback_mult := 1.0
@export var namelist: Array[StringName]
signal action
signal killed
signal bodyenter
var wine_amount = 0
var needs_a_dd = false
var knockback_timer : float = 0
var knockback : Vector2
@export var nerd_level = 1
@export var nerd = false
var nerd_num := []
var nerd_num_answer = 1
var frogged = false
@export var irs = false
func _ready() -> void:
	Global.connect("tick",tick)
	Global.connect("civiltaxes",taxes)
	Global.connect("outrage",outrage)
	$Marker2D/Guy/Hunger.max_value = $FoodTimer.wait_time
	$Marker2D/Guy/Water.max_value = $WaterTimer.wait_time
	$Marker2D/Guy/Hunger.hide()
	$Marker2D/Guy/Water.hide()
	if not irs and not nerd:
		$Marker2D/Guy/Air.hide()
	nerd_level = Global.nerd_level
	_on_timer_4_timeout()
	if not irs:
		Global.dudes += 1
	if nerd:
		if nerd_level > 2:
			_name = namelist[randi_range(0,10)]
		else:
			_name = "brian"
	else:
		_name = namelist[randi_range(0,namelist.size() - 1)]
	$Marker2D/Guy/RichTextLabel.text = "[center][wave freq=13] " + _name
	$Marker2D/Guy.frame = randi_range(0,7)
	if nerd:
		Global.nerd = true
	if irs:
		await get_tree().create_timer(1).timeout
		$IRSShoot.start()

func _process(delta: float) -> void:
	if wine_amount > 0 and $WineTimer.is_stopped():
		$WineTimer.start()
	elif wine_amount == 0:
		$WineTimer.stop()
	if wine_amount >= 5:
		health = 0
	if Global.unlocked.has("Frog in the throat"):
		air -= 0.1 * delta * 60
		if not nerd and not irs:
			$Marker2D/Guy/Air.show()
	for i in $Area2D2.get_overlapping_bodies():
		if i.is_in_group("burger") and recentbody == null and not pissed and not dead and $FoodTimer.time_left < 120:
			recentbody = i
		if i.is_in_group("water") and recentbody == null and not pissed and not dead and $WaterTimer.time_left < 60:
			recentbody = i
	$Marker2D/Guy/Hunger.value = $FoodTimer.time_left
	$Marker2D/Guy/Water.value = $WaterTimer.time_left
	$Marker2D/Guy/Wine.value = $WineTimer.time_left
	if not irs and not nerd:
		$Marker2D/Guy/Air.value = air
	if dead:
		walking = false
	if Global.unlocked.has("Jesus's Touch"):
		$Marker2D/Guy/Water.max_value = 60
		$WaterTimer.wait_time = 60
		$Marker2D/Guy/Wine.show()
		$Marker2D/Guy/Wine/RichTextLabel.text = str(wine_amount)
	if not dead and $FoodTimer.is_stopped() and Global.unlocked.has("Starvation") and not $Marker2D/Guy/Hunger.visible:
		$FoodTimer.start()
		$Marker2D/Guy/Hunger.show()
	if not dead and $WaterTimer.is_stopped() and Global.unlocked.has("Dehydration") and not $Marker2D/Guy/Water.visible:
		$WaterTimer.start()
		$Marker2D/Guy/Water.show()
	if air <= 65 and not frogged and Global.unlocked.has("Frog in the throat"):
		if randi_range(1,20) == 1:
			frogged = true
		else:
			air = 100
	if nerd:
		$Marker2D/Guy/RichTextLabel/TextEdit/MarginContainer/ProgressBar.value = $Timer5.time_left
	nerd_level = Global.nerd_level
	if nerd:
		if $Marker2D/Guy/RichTextLabel/TextEdit/MarginContainer/TextEdit.text == str(nerd_num_answer):
			nerd_num_answer = -10000000000
			$Marker2D/Guy/RichTextLabel/AnimationPlayer.play("nomaths")
			if Global.nerd_level == 1:
				Global.bucks += 125
				$Marker2D/Guy/RichTextLabel/RichTextLabel.text = "+$125"
			if Global.nerd_level == 2:
				Global.bucks += 12500
				$Marker2D/Guy/RichTextLabel/RichTextLabel.text = "+$12.5k"
			if Global.nerd_level == 3:
				Global.bucks += 250000
				$Marker2D/Guy/RichTextLabel/RichTextLabel.text = "+$250k"
			if Global.nerd_level == 4:
				Global.bucks += 25000000
				$Marker2D/Guy/RichTextLabel/RichTextLabel.text = "+$25m"
			$Timer4.start()
			await get_tree().create_timer(1).timeout
			$Marker2D/Guy/RichTextLabel/TextEdit/MarginContainer/TextEdit.text = ""
		pissed = false
		if nerd_level < 2:
			$Marker2D/Guy.texture = load("res://first grader.png")
		else:
			$Marker2D/Guy.texture = load("res://freaking nerd.png")
	if pissed:
		$Marker2D/Guy.hframes = 1
		$Marker2D/Guy.texture = load("res://pissedguy.png")
		speed = 150
		$AnimationPlayer.speed_scale = 1.5
	elif not nerd and not irs:
		$Marker2D/Guy.texture = load("res://lildudes.png")
		speed = 100
		$Marker2D/Guy.hframes = 8
		$AnimationPlayer.speed_scale = 1
	if health <= 0 and not dead:
		$AudioStreamPlayer3.play()
		Global.emit_signal("master_shake",25,10)
		if mousegrabbed:
			Global.mousegrabbed = false
		if nerd:
			Global.nerd = false
		if not irs:
			Global.casualties += 1
			Global.dudes -= 1
		dead = true
		$AnimationPlayer.play("RESET")
		$Sprite2D.show()
		$Marker2D.hide()
		walking = false
		$AnimationPlayer2.play("hurt")
	get_tree().create_tween().tween_property($Node2D,"rotation_degrees",$Node2D2.rotation_degrees,0.2/speed*100).set_trans(Tween.TRANS_CIRC)
	$Marker2D/Guy/RichTextLabel.rotation_degrees = -$Marker2D/Guy.rotation_degrees
	$Marker2D/Guy/Hunger.rotation_degrees = -$Marker2D/Guy.rotation_degrees
	$Marker2D/Guy/Water.rotation_degrees = -$Marker2D/Guy.rotation_degrees
	$Marker2D/Guy/Wine.rotation_degrees = -$Marker2D/Guy.rotation_degrees
	if not irs and not nerd:
		$Marker2D/Guy/Air.rotation_degrees = -$Marker2D/Guy.rotation_degrees
	if not mousegrabbed:
		z_index = global_position.y/2
	else:
		z_index = 4000
	if dead == false:
		if $Node2D2/RayCast2D.is_colliding() and not recentbody and $DirChangeCooldown.is_stopped():
			$DirChangeCooldown.start()
			$Node2D2.rotation_degrees = randf_range(1,360)
		if $Node2D.rotation_degrees > 90 and $Node2D.rotation_degrees < 270:
			$Marker2D.scale.x = 1
			$Marker2D/Guy/RichTextLabel.scale.x = 1
			$Marker2D/Guy/Hunger.scale.x = 1
			$Marker2D/Guy/Water.scale.x = 1
			$Marker2D/Guy/Wine.scale.x = 1
			if not irs and not nerd:
				$Marker2D/Guy/Air.scale.x = 1
		else:
			$Marker2D/Guy/Wine.scale.x = -1
			$Marker2D/Guy/Hunger.scale.x = -1
			$Marker2D/Guy/Water.scale.x = -1
			if not irs and not nerd:
				$Marker2D/Guy/Air.scale.x = -1
			$Marker2D.scale.x = -1
			$Marker2D/Guy/RichTextLabel.scale.x = -1
		if mousegrabbed == true:
			global_position.x = get_global_mouse_position().x + 35
			global_position.y = get_global_mouse_position().y +150
			Global.mousegrabbed = true
			Global.mousepoint = false
 
		if mouseentered == true and Input.is_action_just_pressed("rclick") and not Global.mousegrabbed:
			mousegrabbed = true
		if Input.is_action_just_released("rclick") and mousegrabbed:
			Global.mousegrabbed = false
			mousegrabbed = false
			$Timer2.start()
			walking = false
	if knockback_timer > 0.0:
		if mousegrabbed:
			Global.mousegrabbed = false
		mousegrabbed = false
		$AnimationPlayer.play("idle")
		velocity = knockback * knockback_mult
		if knockback_mult == 0:
			knockback_timer = 0
	elif not mousegrabbed:
		velocity = Vector2.ZERO
		if walking == true:
			if irs and recentbody != null:
				$Marker2D/Guy/RichTextLabel/Marker2D2.look_at(recentbody.global_position)
			global_position += $Node2D.transform.x * speed * delta
			$AnimationPlayer.play("walk")
			if randi_range(1,80) == 1 and $Timer.time_left == 0 and not recentbody:
				$Timer.start()
				$Node2D2.rotation_degrees = randf_range(-360,360)
			elif recentbody != null:
				$Node2D2.look_at(recentbody.global_position)
			if randi_range(1,1000) == 1 and $Timer2.time_left == 0 and not irs and not recentbody :
				$Timer2.start()
				walking = false
		elif spawned:
			velocity = Vector2.ZERO
			$AnimationPlayer.play("idle")
	if recentbody != null and recentbody.dead:
		recentbody = null
	move_and_slide()

func _on_area_2d_mouse_entered() -> void:
	if not irs:
		mouseentered = true
		Global.mousepoint = true


func _on_area_2d_mouse_exited() -> void:
	mouseentered = false
	Global.mousepoint = false


func _on_timer_2_timeout() -> void:
	walking = true

func apply_knockback(direction : Vector2, force : float,duration : float):
	knockback = direction * force
	knockback_timer = duration
	knockback_mult = 1
	$AnimationPlayer3.play("kbmult")

func damage(damage):
	$AudioStreamPlayer4.play()
	health -= damage
	$AnimationPlayer2.play("hurt")


func _on_area_2d_2_body_entered(body: Node2D) -> void:
	if body.is_in_group("dude") and recentbody == null and pissed and body != self and not dead and not body.dead:
		recentbody = body
func _on_area_2d_body_entered(body: Node2D) -> void:
	if pissed and body.is_in_group("dude") and body != self and not dead:
		body.damage(10)
		body.apply_knockback(body.global_position - global_position,15,0.25)
		apply_knockback(global_position - body.global_position,10,0.25)
	elif body != self and not dead and body.is_in_group("burger")  and $FoodTimer.time_left < 120:
		recentbody = null
		body.bite()
		$AudioStreamPlayer2.play()
		health = 100
		body.apply_knockback( body.global_position - global_position,10,0.25)
		$FoodTimer.start()
	elif body != self and not dead and body.is_in_group("water") and $WaterTimer.time_left < 60:
		recentbody = null
		$AudioStreamPlayer.play()
		body.bite()
		if Global.unlocked.has("Jesus's Touch"):
			wine_amount += 1
		body.apply_knockback( body.global_position - global_position,10,0.25)
		$WaterTimer.start()

func un_piss():
	$Marker2D/Guy.frame = randi_range(0,7)


func _on_timer_3_timeout() -> void:
	if Global.unlocked.has("Anger Issues") and not nerd and not irs:
		if randi_range(1,100) <= Global.rage_chance:
			pissed = true


func _on_timer_4_timeout() -> void:
	if nerd and not dead:
		$Marker2D/Guy/RichTextLabel/AnimationPlayer.play("maths")
		nerd_num.clear()
		if nerd_level == 1:
			nerd_num.push_front(randi_range(1,12))
			nerd_num.push_front(randi_range(1,12))
			if randi_range(1,2) == 1:
				$Marker2D/Guy/RichTextLabel/TextEdit/MarginContainer/RichTextLabel.text = "
hey, whats " + str(nerd_num[0]) + " plus " + str(nerd_num[1]) + "?"
				nerd_num_answer = nerd_num[0] + nerd_num[1]
			else:
				$Marker2D/Guy/RichTextLabel/TextEdit/MarginContainer/RichTextLabel.text = "
hey whats " + str(nerd_num[0]) + " minus " + str(nerd_num[1]) + "?"
				nerd_num_answer = nerd_num[0] - nerd_num[1]
		if nerd_level == 2:
			nerd_num.push_front(randi_range(1,12))
			nerd_num.push_front(randi_range(1,12))
			if randi_range(1,1) == 1:
				$Marker2D/Guy/RichTextLabel/TextEdit/MarginContainer/RichTextLabel.text = "
hey whats " + str(nerd_num[0]) + " times " + str(nerd_num[1]) + "?"
				nerd_num_answer = nerd_num[0] * nerd_num[1]
		if nerd_level == 3:
			nerd_num.push_front(randi_range(2,3))
			nerd_num.push_front(randi_range(1,15))
			if randi_range(1,1) == 1:
				$Marker2D/Guy/RichTextLabel/TextEdit/MarginContainer/RichTextLabel.text = "
hey whats " + str(nerd_num[0]) + " to the power of " + str(nerd_num[1]) + "?"
				nerd_num_answer = nerd_num[0] ** nerd_num[1]
		if nerd_level == 4:
			nerd_num.push_front(randi_range(1,100))
			var thing = randi_range(1,3)
			if thing == 1:
				$Marker2D/Guy/RichTextLabel/TextEdit/MarginContainer/RichTextLabel.text = "
hey whats the tangent of " + str(nerd_num[0]) + " roxunded to the nearest tenth?"
				nerd_num_answer = snapped(tan(nerd_num[0]),0.1)
			elif thing == 2:
				$Marker2D/Guy/RichTextLabel/TextEdit/MarginContainer/RichTextLabel.text = "
hey whats the cosine of " + str(nerd_num[0]) + " rounded to the nearest tenth?"
				nerd_num_answer =  snapped(cos(nerd_num[0]),0.1)
			elif thing == 2:
				$Marker2D/Guy/RichTextLabel/TextEdit/MarginContainer/RichTextLabel.text = "
hey whats the sine of " + str(nerd_num[0]) + " rounded to the nearest tenth?"
				nerd_num_answer =  snapped(sin(nerd_num[0]),0.1)
		$Timer5.start()
		await $Timer5.timeout
		if $Timer4.time_left == 0:
			$Marker2D/Guy/RichTextLabel/TextEdit/MarginContainer/TextEdit.text = ""
			$Marker2D/Guy/RichTextLabel/AnimationPlayer.play("nomaths")
			if Global.nerd_level == 1:
				Global.bucks -= 125
				$Marker2D/Guy/RichTextLabel/RichTextLabel.text = "[color=red]-$125"
			if Global.nerd_level == 2:
				Global.bucks -= 12500
				$Marker2D/Guy/RichTextLabel/RichTextLabel.text = "[color=red]-$12.5k"
			if Global.nerd_level == 3:
				Global.bucks -= 250000
				$Marker2D/Guy/RichTextLabel/RichTextLabel.text = "[color=red]-$250k"
			if Global.nerd_level == 4:
				Global.bucks -= 25000000
				$Marker2D/Guy/RichTextLabel/RichTextLabel.text = "[color=red]-$25m"
			$Timer4.start()




func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "spawn":
		walking = true
		spawned = true


func _on_irs_shoot_timeout() -> void:
	if not dead and irs:
		$AudioStreamPlayer5.play()
		Global.emit_signal("master_shake",2.5,5)
		var bul = BULLET.instantiate()
		bul.papa = self
		bul.global_position = $Marker2D/Guy/RichTextLabel/Marker2D2/Sprite2D.global_position * 0.666666666
		bul.rotation_degrees = $Marker2D/Guy/RichTextLabel/Marker2D2.rotation_degrees
		if $Node2D.rotation_degrees > 90 and $Node2D.rotation_degrees < 270:
			$Marker2D/Guy/RichTextLabel/Marker2D2.rot_offset = 15
		else:
			$Marker2D/Guy/RichTextLabel/Marker2D2.rot_offset = -15
		get_tree().current_scene.get_node("CanvasLayer/Everything").add_child(bul)


func un_frog():
	if not dead and not irs and frogged:
		frogged = false
		air = 100
		Global.emit_signal("master_shake",5,5)
		var bul = FROG.instantiate()
		bul.global_position = global_position * 0.666666666
		bul.rotation_degrees = $Node2D2.rotation_degrees
		get_tree().current_scene.get_node("CanvasLayer/Everything").add_child(bul)

func _on_food_timer_timeout() -> void:
	health -= 1000


func _on_water_timer_timeout() -> void:
	health -= 1000


func _on_wine_timer_timeout() -> void:
	if wine_amount > 0:
		wine_amount -= 1

func taxes():
	if randi_range(15,100) == 1 and not dead:
		var bul = IRS.instantiate()
		bul.recentbody = self
		bul.global_position = position + Vector2(randf_range(-100,100),randf_range(-300,300))
		get_tree().current_scene.get_node("CanvasLayer/Everything").add_child(bul)

func outrage():
	if randi_range(1,2) == 1:
		pissed = true


func _on_air_timer_timeout() -> void:
	if air <= 0 and not dead:
		air = 0
		damage(5)

func tick(dmg):
	damage(dmg)
