extends Node2D

var pressed = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$RichTextLabel3.text = "Run Time: "+ str(snappedf(Global.runtime,0.01)) 
	$RichTextLabel4.text = "Civillians lost: "+ str(Global.casualties) 
	$RichTextLabel5.text = "Final Money: $" + str(format_number(Global.bucks))
	if Global.worthy:
		$Sprite2D2.texture = load("res://worthyreal.png")
		$RichTextLabel2.text = "old age"
	else:
		$RichTextLabel2.text = Global.damage_source
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	if not pressed:
		pressed = true
		Global.reset()
		$AnimationPlayer.play_backwards("new_animation_2")
		await $AnimationPlayer.animation_finished
		get_tree().change_scene_to_file("res://main_screen.tscn")

#by njamster on godot forums, thanks njamster!
func format_number(n: int) -> String:
	if n >= 1_000_000_000:
		# ran for every number <n> greater or equal to a trillion
		var i:float = snapped(float(n)/1_000_000_000, .01)
		return str(i).replace(",", ".") + "B"
	elif n >= 1_000_000:
		# ran for every number <n> smaller than 1 trillion BUT
		# still greater or equal to 1 million
		var i:float = snapped(float(n)/1_000_000, .01)
		return str(i).replace(",", ".") + "M"
	elif n >= 1_000:
		# ran for every number <n> smaller than 1 million BUT
		# still greater or equal to 1 thousand
		var i:float = snapped(float(n)/1_000, .01)
		return str(i).replace(",", ".") + "k"
	else:
		# ran otherwise
		return str(n)
