extends Sprite2D
var what := true
var speedthing := 0
const CURSOR = preload("res://cursor.tscn")
var child_count = 100
@export var spawns := true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	scale = Vector2(2,2)
	DisplayServer.mouse_set_mode(DisplayServer.MOUSE_MODE_HIDDEN)
	if not what:
		z_index = -100
		$"../AnimationPlayer2".play("fade")
		speedthing = 10
	else:
		z_index = 100
		Global.cursorspeedthing = 0.075


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if what:
		texture = load("res://cursorgrab.png")
		z_index = 15
		global_position = get_global_mouse_position()
	if Global.mousegrabbed:
		if not what:
			texture = load("res://cursorgrab2.png")
		else:
			texture = load("res://cursorgrab.png")
	elif Global.mousepoint:
		if not what:
			texture = load("res://cursor_point_2.png")
		else:
			texture = load("res://cursor_point.png")
	else:
		if not what:
			texture = load("res://cursor2.png")
		else:
			texture = load("res://cursor.png")
		
	if not what:
		get_tree().create_tween().tween_property(self,"global_position",get_global_mouse_position(),speedthing).set_trans(Tween.TransitionType.TRANS_QUAD)
	if what and spawns:
		var cursor = CURSOR.instantiate()
		cursor.scale = Vector2(0.3,0.3)
		cursor.layer = 1000
		cursor.get_child(0).what = false
		cursor.get_child(0).global_position = global_position
		cursor.get_child(0).rotation_degrees = rotation_degrees
		cursor.get_child(0).scale = scale
		get_parent().add_child(cursor)
		await get_tree().create_timer(0.1).timeout
func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("click") and what:
		$"../AnimationPlayer".stop()
		$"../AnimationPlayer".play("click")




func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "fade":
		get_parent().queue_free()
		Global.cursorspeedthing -= 0.07
