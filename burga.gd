extends CharacterBody2D
@export var amount = 4
var knockback_timer : float = 0
var knockback : Vector2
var dead = false
@export var knockback_mult := 1.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	z_index = global_position.y/2 + 6
	if knockback_timer > 0.0:
		$AnimationPlayer.play("idle")
		velocity = knockback * knockback_mult
		if knockback_mult == 0:
			knockback_timer = 0
	move_and_slide()

func bite():
	amount -= 1
	$Sprite2D.frame += 1
	if amount <= 0:
		queue_free()
func apply_knockback(direction : Vector2, force : float,duration : float):
	knockback = direction * force /2
	knockback_timer = duration
	$AnimationPlayer.play("RESET")
	$AnimationPlayer3.play("kbmult")
