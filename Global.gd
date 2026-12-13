extends Node
var mousegrabbed = false
var mousepoint = false
var bucks := 10.0
var cursorspeedthing
var money_per_dude = 1
var money_per_second := 0.00
var gun_mode = true
var money_mult = 1
var dudes = 0
var casualties = 0
var runtime = 0
var health : float = 100.0
signal click(sender)
signal master_shake(shake,fade)
var popupspeed = 30
var air = 100
var unlocked = []
var civillain_cap = 10
var rage_chance = 0
var air_speed = 0.1
var player_pos : Vector2 = Vector2.ZERO
var nerd = false
var nerd_level = 0
var hunger := 300.000
signal damage(damage)
var max_health = 100
var speed_mult = 1.0
var damage_source : String
signal pointgain(gain:int,reason:String)
signal civiltaxes()
signal outrage
signal tick(dmg)
var worthy = false
var upgrade_amount = 0
var bought_amount = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	damage.connect(_damage)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	Global.health += 0.0025
	if air > 100:
		air = 100
	if air < 0:
		air = 0
	if health > max_health:
		health = max_health
	money_per_second = float(money_per_dude * dudes) * money_mult
	bucks += snappedf(money_per_second * delta,0.01)
	runtime += snappedf(1 * delta,0.01)

func _damage(dmg):
	pass

func reset():
	mousegrabbed = false
	mousepoint = false
	bucks = 10.0
	cursorspeedthing
	money_per_dude = 1
	money_per_second = 0.00
	gun_mode = true
	money_mult = 1
	dudes = 0
	casualties = 0
	runtime = 0
	health = 100.0
	popupspeed = 30
	air = 100
	unlocked = []
	civillain_cap = 10
	rage_chance = 0
	air_speed = 0.1
	player_pos = Vector2.ZERO
	nerd = false
	nerd_level = 0
	hunger = 300.000
	max_health = 100
	speed_mult = 1.0
	damage_source = ""
	worthy = false
	upgrade_amount = 0
	bought_amount = 0
	# Called when the node enters t
