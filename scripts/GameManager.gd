extends Node
class_name GameManager

signal spawn_boss(boss_number)
signal boss_defeated()

@onready var labelEXP = $exp
@onready var labelLevel = $ProgressBar/level
@onready var label = $VBoxContainer/label
@onready var labelHR = $"VBoxContainer/Miles per hr"
@onready var labelGears = $gears

signal exp_gained(growth_data)
var level_multiply = 1
var current_level = 1
var player_exp = 1
var miles = 0
var base_miles_per_second = 20
var max_scroll_speed = 30
var exp_total = 0
var exp_req = get_req_exp(current_level + 1)
var total_miles_per_second = 0
var engine_type = 1
var current_boss = 0
var boss_fight_active = false
var engine_multiplier = 1
var extra_damage = 0 
var current_extra_damage = 0
var total_miles = 0
var cars_destroyed_total = 0
var gears = 0
@onready var shop_variables = $"../shop"

func update_current_boss():
	current_boss += 1
	boss_fight_active = true
	emit_signal("spawn_boss", current_boss)

func update_score(delta):
	if boss_fight_active == false:
		total_miles_per_second = base_miles_per_second * level_multiply * engine_multiplier
		miles += delta * total_miles_per_second * level_multiply * engine_multiplier
		total_miles += delta * total_miles_per_second * level_multiply * engine_multiplier
		gain_exp(total_miles_per_second * delta)
		
		# boss fight triggers
		if total_miles_per_second >= 10 and current_boss == 0:
			update_current_boss()
		#if total_miles_per_second >= 30 and current_boss == 1:
			#pass
		
func update_score_ui():
	label.text = str(snapped(miles, 1)) 
	labelHR.text = str(total_miles_per_second) + " miles/second"
	labelLevel.text = str(current_level)
	labelEXP.text = str(snapped(exp_total, 1))
	labelGears.text = str(gears)

func _process(delta):
	update_score(delta)
	update_score_ui()

func get_req_exp(level):
	return round(pow(level, 2) + level * 100 + 1500)

func level_up():
		current_level += 1
		exp_req = get_req_exp(current_level + 1)
		level_multiply += 0.1

func gain_exp(amount):
	exp_total += amount
	player_exp += amount
	var growth_data = []
	while player_exp >= exp_req:
		player_exp -= exp_req
		growth_data.append([exp_req, exp_req])
		level_up()
	growth_data.append([player_exp, exp_req])
	emit_signal("exp_gained", growth_data)
	
func car_destroyed(amount_cars):
	cars_destroyed_total += amount_cars

func stop_boss_fight():
	emit_signal("boss_defeated")
	boss_fight_active = false

func gain_gears(amount_gears):
	gears += amount_gears
	
func upgrade_engine():
	match engine_type:
		1:
			if miles >= 1000:
				miles -= 1000
				engine_multiplier = engine_multiplier * 2 
				return true
			else:
				return false
		2:
			if miles >= 1000 * 20:
				miles -= (1000 * 20)
				engine_multiplier = engine_multiplier * 2
				return true
			else:
				return false
		3:
			if miles >= (1000 * 20 * 20):
				miles -= (1000 * 20 * 20)
				engine_multiplier = engine_multiplier * 2	
				return true
			else:
				return false
		_: 
			return false
	#if engine_type == 1 and miles >= 1000:
		#miles -= 1000
		#engine_multiplier = engine_multiplier * 2
		#return true 
	#elif engine_type == 2 and miles >= (1000 * 20):
		#miles -= (1000 * 20)
		#engine_multiplier = engine_multiplier * 2
		#return true
	#elif engine_type == 3 and miles >= (1000 * 20 * 20):
		#miles -= (1000 * 20 * 20)
		#engine_multiplier = engine_multiplier * 2	
		#return true
	#else:
		#return false
		
func upgrade_damage():
	if current_extra_damage == 0 and miles >= 10000:
		current_extra_damage += 1
		miles -= 10000
		return true
	else:
		return false 

var upgrades = {
	0: {
		"Name": "engine",
		"Des": "increases miles/second by 100%" 
	},
	1: {
		"Name": "explosive bumpers",
		"Des": "increases damage by 1"
	},
	
} 
