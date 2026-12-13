extends Node2D
var damage : float= 10
var accel = 3500* 0.25
var papa : Node
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Sprite2D.rotation_degrees = -rotation_degrees
	global_position += transform.x * accel * delta



func _on_body_entered(body: Node2D) -> void:
	if not body == papa:
		$CollisionShape2D.set_deferred("disabled",false)
		accel = 0
		if body.is_in_group("dude"):
			if body.is_in_group("player"):
				Global.damage_source = "Tax Fraud Punishment"
			body.damage(damage)
			if accel > 0:
				body.apply_knockback( body.global_position - global_position,20,0.25)
			else:
				body.apply_knockback( body.global_position - global_position,20,0.25)
		queue_free()


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("slappy"):
		$AudioStreamPlayer.play()
		accel *= 2.5
		papa = area
		accel *= -1
		damage = 25
