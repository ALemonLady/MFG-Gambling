extends Node2D
const EXPLOSION = preload("uid://ckqj334rr2vla")
var sufficed = false
var lasers = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Global.unlocked.has("Futuristic Weaponry"):
		lasers = false
	if not lasers:
		$Area2D/CollisionShape2D2.queue_free()
		$Area2D/CollisionShape2D3.queue_free()
		$Node2D.queue_free()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	for i in $Area2D.get_overlapping_bodies():
		if i.is_in_group("player") and not sufficed:
			sufficed= true
			Global.emit_signal("damage",7.5)
			if not lasers:
				Global.damage_source = "terrorist attack"
			else:
				Global.damage_source = "sci-fi terrorist attack"


func boom():
	Global.emit_signal("master_shake",50,10)
	var boom = EXPLOSION.instantiate()
	boom.global_position = global_position * 0.6666666
	get_tree().current_scene.get_node("CanvasLayer/Everything").add_child(boom)
	await get_tree().create_timer(0.5).timeout
	queue_free()
