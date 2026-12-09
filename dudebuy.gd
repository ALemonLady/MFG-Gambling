extends Node

const DUDE = preload("uid://3yrct2k1cxpb")


func buy():
	var dud = DUDE.instantiate()
	dud.global_position = Vector2(randi_range(0,1200),randi_range(0,2100))
	get_tree().current_scene.get_node("CanvasLayer/Everything").add_child(dud)
