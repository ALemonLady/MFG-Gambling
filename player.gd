extends CharacterBody2D

var maxspeed = 400.0
var direction = 0
var sprinting: bool = false
var accelleration = 10
var knockback_timer : float = 0
var knockback : Vector2
var friction = 16
func _physics_process(delta: float) -> void:
	if knockback_timer > 0.0:
		velocity = knockback
		knockback_timer -= delta
		if knockback_timer <= 0.0:
			knockback = Vector2.ZERO
	else:
		var input =Vector2(
			Input.get_action_strength("right") - Input.get_action_strength("left"),
			Input.get_action_strength("down") - Input.get_action_strength("up")
		).normalized()
		if input:
			$AnimationPlayer.play("walk")
		else:
			$AnimationPlayer.play("idle")
		var lerp_weight = delta * (accelleration if input else friction)
		velocity = lerp(velocity, input * maxspeed, lerp_weight)
		if velocity.x > 0:
			$Marker2D.scale.x = -1
			$Marker2D/Guy/RichTextLabel.scale.x = -1
		else:
			$Marker2D.scale.x = 1
			$Marker2D/Guy/RichTextLabel.scale.x = 1
	move_and_slide()

func _process(delta: float) -> void:
	get_tree().create_tween().tween_property($Node2D,"rotation_degrees",$Node2D2.rotation_degrees,0.25).set_trans(Tween.TRANS_CIRC)
	$Marker2D/Guy/RichTextLabel.rotation_degrees = -$Marker2D/Guy.rotation_degrees
	z_index = global_position.y/2
	$Marker2D/Guy/Marker2D2.look_at(get_global_mouse_position())
	
	
	
	
	
	if Input.is_action_just_pressed("click") and Global.gun_mode and $Timer.time_left == 0:
		$Timer.start()
		$AnimationPlayer2.play("slap")



func apply_knockback(direction : Vector2, force : float,duration : float):
	knockback = direction * force
	knockback_timer = duration


func _on_slapbox_body_entered(body: Node2D) -> void:
	if body.is_in_group("dude"):
		body.damage(5)
		body.apply_knockback( body.global_position - global_position,25,0.25)
		if body.pissed:
			body.un_piss()
			body.pissed = false
