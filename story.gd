extends Node2D
var story = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if not OS.get_name() == "Web":
		story = true
		$AnimationPlayer.play("new_animation")
		$AnimatedSprite2D.show()
		$RichTextLabel.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("click") and not story:
		story = true
		$AnimationPlayer.play("new_animation")
		$AnimatedSprite2D.show()
		$RichTextLabel.hide()
	if Input.is_action_just_pressed("pause") or Input.is_action_just_pressed("space") and story:
		get_tree().change_scene_to_file("res://title.tscn")

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	get_tree().change_scene_to_file("res://title.tscn")
