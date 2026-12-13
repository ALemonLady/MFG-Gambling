extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Sprite2D.frame = randi_range(0,15)
	if $Sprite2D.frame == 0:
		$Sprite2D/RichTextLabel.text = "peptos.png"
	if $Sprite2D.frame == 1:
		$Sprite2D/RichTextLabel.text = "you should follow ALemonLady on newgrounds.png"
	if $Sprite2D.frame == 2:
		$Sprite2D/RichTextLabel.text = "idk man why is this an ad.png"
	if $Sprite2D.frame == 3:
		$Sprite2D/RichTextLabel.text = "dude what even is that.png"
	if $Sprite2D.frame == 4:
		$Sprite2D/RichTextLabel.text = "you probably shouldnt.png"
	if $Sprite2D.frame == 5:
		$Sprite2D/RichTextLabel.text = "hotdoghotdog.png"
	if $Sprite2D.frame == 6:
		$Sprite2D/RichTextLabel.text = "brrrr these singles sure are cold.png"
	if $Sprite2D.frame == 7:
		$Sprite2D/RichTextLabel.text = "moo.png"
	if $Sprite2D.frame == 8:
		$Sprite2D/RichTextLabel.text = "diagonal.png"
	if $Sprite2D.frame == 9:
		$Sprite2D/RichTextLabel.text = "is this legal.png"
	if $Sprite2D.frame == 10:
		$Sprite2D/RichTextLabel.text = "its right there you tool.png"
	if $Sprite2D.frame == 11:
		$Sprite2D/RichTextLabel.text = "im getting this for christmas.png"
	if $Sprite2D.frame == 12:
		$Sprite2D/RichTextLabel.text = "facts.png"
	if $Sprite2D.frame == 13:
		$Sprite2D/RichTextLabel.text = "these cost a lot of money how did you forget.png"
	if $Sprite2D.frame == 14:
		$Sprite2D/RichTextLabel.text = "facts_2.png"
	if $Sprite2D.frame == 15:
		$Sprite2D/RichTextLabel.text = "hi.png"
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	$AnimationPlayer.play_backwards("new_animation_2")
	await $AnimationPlayer.animation_finished
	queue_free()
