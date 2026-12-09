extends Node

const DUDE = preload("res://mathnerd.tscn")


func buy():
	Global.nerd_level += 1
	if not Global.nerd:
		var dud = DUDE.instantiate()
		dud.global_position = Vector2(randi_range(0,1200),randi_range(0,2100))
		get_tree().current_scene.get_node("CanvasLayer/Everything").add_child(dud)
