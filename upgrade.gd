extends Node2D
var clicked = false
@export var _name : StringName
@export_multiline() var description : String
@export var cost : int
@export var display_cost : String
@export var buy_cap : int = 1
@export var exponential_increase : float = 1
@export var script_to_run :Script
@export var parent : Node2D
@export var image : Texture2D
const DIAMONDTHING = preload("uid://cejp185ijt1it")

var num_bought:int = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.upgrade_amount += 1
	Global.connect("click",external_input)
	if script_to_run != null:
		$Node.set_script(script_to_run)
	$Button/Sprite2D/Sprite2D2.texture = image
	if parent != null:
		$Line2D.add_point(Vector2(0,0))
		$Line2D.add_point(parent.position - position)
	buy()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if _name == "Civillian":
		buy_cap = Global.civillain_cap
	$Sprite2D/RichTextLabel4.text = "$" + str(format_number(cost))
	$Sprite2D/RichTextLabel.text = _name
	$Sprite2D/RichTextLabel2.text = str(num_bought) + "/" + str(buy_cap)
	$Sprite2D/RichTextLabel3.text = description
	
	if _name == "Worthy":
		if Global.upgrade_amount <= Global.bought_amount:
			show()
		else:
			hide()
	else:
		if parent != null and parent.num_bought < 1:
			hide()
		else:
			show()


func _on_button_pressed() -> void:
	if not clicked:
		Global.emit_signal("click",self)
		clicked = true
		$"../Camera2D".global_position = global_position
		$"../Camera2D".desired_zoom = Vector2(1,1)
		#get_tree().create_tween().tween_property($"../Camera2D","zoom",Vector2(3,3),0.25).set_trans(Tween.TRANS_BACK)
		$AnimationPlayer.stop()
		$AnimationPlayer.play("pop")
	else:
		clicked = false
		$AnimationPlayer.play_backwards("close")

func external_input(source):
	if source != self and clicked:
		
		$Button/Ui_Animation.off_hover()
		clicked = false
		$AnimationPlayer.play("RESET")
		$AnimationPlayer.play_backwards("close")

func diamond():
	var d = DIAMONDTHING.instantiate()
	d.global_position = global_position
	get_parent().add_child(d)


func buy() -> void:
	#if Global.bucks >= cost and num_bought < buy_cap:
		if _name == "Royal Feast":
			if Global.hunger > 240:
				return
		$AudioStreamPlayer3.play()
		Global.unlocked.push_front(str(_name))
		Global.bucks -= cost
		if script_to_run != null and not _name == "Worthy": 
			$Node.buy()
		$AnimationPlayer.play("new_animation")
		num_bought += 1
		if num_bought == 1:
			Global.bought_amount += 1
		if buy_cap > 1:
			cost = round(float(cost)*exponential_increase)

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

func _on_button_mouse_entered() -> void:
	Global.gun_mode = false


func _on_button_mouse_exited() -> void:
	Global.gun_mode = true
