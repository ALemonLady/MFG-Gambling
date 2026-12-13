extends CanvasLayer
var lowtaperfade: float = 10
var rng = RandomNumberGenerator.new()
var shake_strength: float = 0.0
var randomStrength : float = 25.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if lowtaperfade > 0:
		shake_strength = lerpf(shake_strength,0,lowtaperfade * delta)
		
		offset = randomOffset()

func randomOffset() -> Vector2:
	return Vector2(rng.randf_range(-shake_strength, shake_strength),rng.randf_range(-shake_strength, shake_strength))
func applyshake(shake,fade):
	randomStrength = shake
	lowtaperfade = fade
	shake_strength = randomStrength



func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	await get_tree().create_timer(1).timeout
	get_tree().paused = false
	get_tree().change_scene_to_file("res://death.tscn")
