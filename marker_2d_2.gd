extends Node2D
var rot_offset := 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	rotation_degrees = wrap(rotation_degrees, 0 , 360) + rot_offset
	if rotation_degrees > 90 and rotation_degrees < 270:
		scale.y = -1
		z_index = 1
	else:
		z_index = -1
		scale.y = 1
	if rot_offset > 0:
		rot_offset -= 2.5
	if rot_offset < 0:
		rot_offset += 2.5
