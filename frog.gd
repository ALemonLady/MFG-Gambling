extends Node2D
var damage : float= 10
var accel = 1000
var papa : Node
@export var accel_mult = 1.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Sprite2D.rotation_degrees = -rotation_degrees
	global_position += transform.x * accel * accel_mult * delta 
