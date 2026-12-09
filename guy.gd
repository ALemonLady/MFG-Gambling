extends CharacterBody2D
var walking = true
var dead = false
@export var speed = 100
var grabbed =false
var grabbedparent = null
var mousegrabbed = false
var mouseentered = false
var wallcolliding
var prevposition: Vector2
var _name
var health = 100
const BULLET = preload("uid://etlmg8tdviyo")

var pissed = false
@export var recentbody : Node
@export var knockback_mult := 1.0
@export var namelist: Array[StringName]
signal action
signal killed
signal bodyenter
var knockback_timer : float = 0
var knockback : Vector2
@export var nerd_level = 1
@export var nerd = false
var nerd_num := []
var nerd_num_answer = 1
@export var irs = false
func _ready() -> void:
	nerd_level = Global.nerd_level
	_on_timer_4_timeout()
	Global.dudes += 1
	if nerd:
		if nerd_level > 2:
			_name = namelist[randi_range(0,10)]
		else:
			_name = "brian"
	else:
		_name = namelist[randi_range(0,103)]
	$Marker2D/Guy/RichTextLabel.text = "[center][wave freq=13] " + _name
	$Marker2D/Guy.frame = randi_range(0,7)
	if nerd:
		Global.nerd = true
	if irs:
		await get_tree().create_timer(1).timeout
		$Timer4.start()


func _process(delta: float) -> void:
	if irs and speed > 25:
		speed -= 0.25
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
				Global.bucks += 1000
				$Marker2D/Guy/RichTextLabel/RichTextLabel.text = "+$1000"
			if Global.nerd_level == 3:
				Global.bucks += 10000
				$Marker2D/Guy/RichTextLabel/RichTextLabel.text = "+$10000"
			if Global.nerd_level == 4:
				Global.bucks += 100000
				$Marker2D/Guy/RichTextLabel/RichTextLabel.text = "+$100000"
			if Global.nerd_level == 5:
				Global.bucks += 1000000
				$Marker2D/Guy/RichTextLabel/RichTextLabel.text = "+$1000000"
			$Timer4.start()
			await get_tree().create_timer(1).timeout
			$Marker2D/Guy/RichTextLabel/TextEdit/MarginContainer/TextEdit.text = ""
		pissed = false
		if nerd_level < 4:
			$Marker2D/Guy.texture = load("res://first grader.png")
		else:
			$Marker2D/Guy.texture = load("res://freaking nerd.png")
	if pissed:
		$Marker2D/Guy.hframes = 1
		$Marker2D/Guy.texture = load("res://pissedguy.png")
		speed = 250
		$AnimationPlayer.speed_scale = 2.5
	elif not nerd and not irs:
		$Marker2D/Guy.texture = load("res://lildudes.png")
		speed = 100
		$Marker2D/Guy.hframes = 8
		$AnimationPlayer.speed_scale = 1
		recentbody = null
	if health <= 0 and not dead:
		if nerd:
			Global.nerd = false
		Global.dudes -= 1
		dead = true
		$AnimationPlayer.play("RESET")
		$Sprite2D.show()
		$Marker2D.hide()
		walking = false
		$AnimationPlayer2.play("hurt")
	get_tree().create_tween().tween_property($Node2D,"rotation_degrees",$Node2D2.rotation_degrees,0.25/speed/100).set_trans(Tween.TRANS_CIRC)
	$Marker2D/Guy/RichTextLabel.rotation_degrees = -$Marker2D/Guy.rotation_degrees
	if not mousegrabbed:
		z_index = global_position.y/2
	else:
		z_index = 4000
	if dead == false:
		if $Node2D2/RayCast2D.is_colliding() and not pissed and not irs:
			$Node2D2.rotation_degrees = randf_range(1,360)
		if $Node2D.rotation_degrees > 90 and $Node2D.rotation_degrees < 270:
			$Marker2D.scale.x = 1
			$Marker2D/Guy/RichTextLabel.scale.x = 1
		else:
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
			if irs:
				global_position -= $Node2D.transform.x * speed * delta
			else:
				global_position += $Node2D.transform.x * speed * delta
			$AnimationPlayer.play("walk")
			if randi_range(1,80) == 1 and $Timer.time_left == 0 and not pissed and not irs:
				$Timer.start()
				
				$Node2D2.rotation_degrees = randf_range(1,360)
			elif pissed  or irs:
				if recentbody != null:
					$Node2D2.look_at(recentbody.global_position)
			if randi_range(1,1000) == 1 and $Timer2.time_left == 0:
				$Timer2.start()
				walking = false
		else:
			velocity = Vector2.ZERO
			$AnimationPlayer.play("idle")
	if recentbody != null and recentbody.dead:
		recentbody = null
	move_and_slide()


func _on_area_2d_mouse_entered() -> void:
	mouseentered = true
	if Input.is_action_pressed("rclick"):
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
	health -= damage
	$AnimationPlayer2.play("hurt")


func _on_area_2d_2_body_entered(body: Node2D) -> void:
	if body.is_in_group("dude") and recentbody == null and pissed and body != self and not dead and not body.dead:
		recentbody = body


func _on_area_2d_body_entered(body: Node2D) -> void:
	if pissed and body.is_in_group("dude") and body != self and not dead:
		body.damage(10)
		body.apply_knockback(body.global_position - global_position,5,0.25)
		

func un_piss():
	$Marker2D/Guy.frame = randi_range(0,7)


func _on_timer_3_timeout() -> void:
	if Global.unlocked.has("Anger Issues"):
		if randi_range(Global.rage_chance,100) <= Global.rage_chance:
			pissed = true


func _on_timer_4_timeout() -> void:
	if nerd:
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
			nerd_num.push_front(randi_range(1,100))
			nerd_num.push_front(randi_range(1,100))
			if randi_range(1,2) == 1:
				$Marker2D/Guy/RichTextLabel/TextEdit/MarginContainer/RichTextLabel.text = "
hey whats " + str(nerd_num[0]) + " plus " + str(nerd_num[1]) + "?"
				nerd_num_answer = nerd_num[0] + nerd_num[1]
			else:
				$Marker2D/Guy/RichTextLabel/TextEdit/MarginContainer/RichTextLabel.text = "
hey whats " + str(nerd_num[0]) + " minus " + str(nerd_num[1]) + "?"
				nerd_num_answer = nerd_num[0] - nerd_num[1]
		if nerd_level == 3:
			nerd_num.push_front(randi_range(1,12))
			nerd_num.push_front(randi_range(1,12))
			if randi_range(1,2) == 1:
				$Marker2D/Guy/RichTextLabel/TextEdit/MarginContainer/RichTextLabel.text = "
hey whats " + str(nerd_num[0]) + " times " + str(nerd_num[1]) + "?"
				nerd_num_answer = nerd_num[0] / nerd_num[1]
			else:
				$Marker2D/Guy/RichTextLabel/TextEdit/MarginContainer/RichTextLabel.text = "
hey whats " + str(nerd_num[0]) + " divided by " + str(nerd_num[1]) + "?"
				nerd_num_answer = nerd_num[0] * nerd_num[1]
		if nerd_level == 4:
			nerd_num.push_front(randi_range(1,15))
			nerd_num.push_front(randi_range(2,3))
			if randi_range(1,1) == 1:
				$Marker2D/Guy/RichTextLabel/TextEdit/MarginContainer/RichTextLabel.text = "
hey whats " + str(nerd_num[0]) + " to the power of " + str(nerd_num[1]) + "?"
				nerd_num_answer = nerd_num[0] ** nerd_num[1]
		if nerd_level == 5:
			nerd_num.push_front(randi_range(1,100))
			var thing = randi_range(1,3)
			if thing == 1:
				$Marker2D/Guy/RichTextLabel/TextEdit/MarginContainer/RichTextLabel.text = "
hey whats the tangent of " + str(nerd_num[0]) + " rounded to the nearest tenth?"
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
				Global.bucks -= 1000
				$Marker2D/Guy/RichTextLabel/RichTextLabel.text = "[color=red]-$1k"
			if Global.nerd_level == 3:
				Global.bucks -= 10000
				$Marker2D/Guy/RichTextLabel/RichTextLabel.text = "[color=red]-$10k"
			if Global.nerd_level == 4:
				Global.bucks -= 100000
				$Marker2D/Guy/RichTextLabel/RichTextLabel.text = "[color=red]-$100k"
			if Global.nerd_level == 5:
				Global.bucks -= 1000000
				$Marker2D/Guy/RichTextLabel/RichTextLabel.text = "[color=red]-$1m"
			$Timer4.start()


func _on_irs_shoot_timeout() -> void:
	var bul = BULLET.instantiate()
	bul.global_position = $Marker2D/Guy/RichTextLabel/Marker2D2/Sprite2D/Marker2D.global_position
	if $Node2D.rotation_degrees > 90 and $Node2D.rotation_degrees < 270:
		$Marker2D/Guy/RichTextLabel/Marker2D2.rot_offset =25
	else:
		$Marker2D/Guy/RichTextLabel/Marker2D2.rot_offset =-25
	bul.rotation_degrees = $Marker2D/Guy/RichTextLabel/Marker2D2.rotation_degrees
	get_parent().add_child(bul)
