extends Node
var mousegrabbed = false
var mousepoint = false
var bucks := 10000000.0
var cursorspeedthing
var money_per_dude = 1
var money_per_second := 0.00
var gun_mode = true
var money_mult = 1
var dudes = 0
var health : float = 100.0
signal click(sender)
var air = 100
var unlocked = []
var rage_chance = 0
var air_speed = 0.1
var nerd = false
var nerd_level = 1
signal damage(damage)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	damage.connect(_damage)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if air > 100:
		air = 100
	if air < 0:
		air = 0
	money_per_second = float(money_per_dude * dudes) * money_mult
	bucks += snappedf(money_per_second * delta,0.01)

func _damage(dmg):
	health -= dmg
