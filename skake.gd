extends Sprite2D

@export var shaking = false
@export var _offset = 3
@export var use_default = false
var default_offest = offset
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if shaking:
		if hframes > 1:
			frame = 1
		offset.x = randf_range(-_offset + default_offest.x,_offset+ default_offest.x)
		offset.y = randf_range(-_offset+ default_offest.y,_offset+ default_offest.y)
	else:
		frame = 0
		if use_default:
			offset = default_offest
		else:
			offset = Vector2(0,0)
