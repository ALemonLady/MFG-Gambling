class_name Ui_Animation extends Node

@export var from_center:bool = true
@export var hoverscale := Vector2(2,2)
@export var hoverscalebetter := Vector2(2.2,2.2)
@export var rate:float = 0.5
@export var transition: Tween.TransitionType
@export var click_transition: Tween.TransitionType
var target
@export var sounds = false
var clicked = false
var target_scale:Vector2
var stophover:bool=false

func _ready() -> void:
	target = get_parent()
	connection()
	call_deferred("set_up")
func set_up():
	if from_center: 
		target_scale = target.scale

func connection():
	get_parent().mouse_entered.connect(on_hover)
	get_parent().mouse_exited.connect(off_hover)
	get_parent().pressed.connect(click)
func on_hover():
	if sounds:
		$AudioStreamPlayer2.play()
	tween("scale",hoverscale,rate)

func off_hover():
	if get_tree() != null:
		tween("scale",target_scale,rate)
func click():
	if clicked == false:
		if sounds:
			$AudioStreamPlayer.play()
		clicked = true
		tween("scale",hoverscalebetter,0.1)
		if get_tree() != null:
			await get_tree().create_timer(0.1).timeout
		tween("scale",hoverscale,0.25)
		clicked = false
func tween(property:String,value,seconds:float) -> void:
	if get_tree() != null:
		var tweenthing = get_tree().create_tween()
		if value == hoverscalebetter:
			tweenthing.tween_property(target,property,value,seconds).set_trans(click_transition)
		else:
			tweenthing.tween_property(target,property,value,seconds).set_trans(transition)
