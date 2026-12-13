extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if randi_range(1,1000) == 1 and Global.unlocked.has("TrapDoor") and not $AnimationPlayer.is_playing():
		$AnimationPlayer.play("new_animation")
	if Global.unlocked.has("TrapDoor"):
		$Sprite2D.show()


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("slappy"):
		$AnimationPlayer.play("RESET")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "new_animation":
		Global.health = 0
		Global.damage_source = "undescribeable horrors"
