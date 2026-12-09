extends CharacterBody2D

var speed = 500
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	randomize()
	scale = Vector2(randf_range(0.9,1.1),randf_range(0.9,1.1))
	velocity = Vector2.ZERO
	speed *= randf_range(0.9,1.1)
	velocity.x = [-1, 1][randi() % 2]
	velocity.y = [-0.8, 0.8][randi() % 2]


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var collision_object = move_and_collide(velocity * speed * delta)
	if collision_object:
		velocity = velocity.bounce(collision_object.get_normal())
		modulate.r8 = randi_range(1,255)
		modulate.g8 = randi_range(1,255)
		modulate.b8 = randi_range(1,255)
