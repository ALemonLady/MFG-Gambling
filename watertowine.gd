extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.unlocked.has("Jesus's Touch"):
		texture = load("res://wine-Sheet.png")
	else:
		texture = load("res://waltah.png")
