extends Node
class_name GameManager

signal spawn_boss(boss_number)
signal boss_defeated()

@onready var labelEXP = $exp
@onready var labelLevel = $ProgressBar/level
@onready var label = $VBoxContainer/label
@onready var labelHR = $"VBoxContainer/Miles per hr"
@onready var labelGears = $gears

const MAX_SCROLL_SPEED = 30

signal exp_gained(growth_data)
var level_multiplier = 1
var current_level = 1
var player_exp = 1
var exp_total = 0
var exp_req = get_req_exp(current_level + 1)

var miles = 0
var base_miles_per_second = 1
var current_miles_per_second = 1
var max_miles_per_second = 1
var acceleration = 1

var engine_level = 1
var engine_multiplier = 1

var extra_damage = 0
var current_extra_damage = 0

# stats
var total_miles = 0
var cars_destroyed_total = 0

var gears = 0

var current_boss = 0
var boss_fight_active = false

@onready var shop_variables = $"../shop"
@onready var curr_acceleration: Label = $"VBoxContainer/Miles per hr/curr acceleration"



func update_current_boss():
	current_boss += 1
	boss_fight_active = true
	emit_signal("spawn_boss", current_boss)

func update_score(delta):
	if boss_fight_active == false:
		if current_miles_per_second < max_miles_per_second:
			current_miles_per_second += acceleration * delta
			
		max_miles_per_second = (base_miles_per_second + production_gear()) * level_multiplier * engine_multiplier
		miles += delta * current_miles_per_second * level_multiplier * engine_multiplier
		total_miles += delta * max_miles_per_second * level_multiplier * engine_multiplier
		gain_exp(max_miles_per_second * delta)
		#print("current:", current_miles_per_second)
		#print("max:", max_miles_per_second)
		
		# boss fight triggers
		if current_miles_per_second >= 10000000 and current_boss == 0:
			update_current_boss()
		#if current_miles_per_second >= 30 and current_boss == 1:
			#pass
		
func update_score_ui():
	label.text = str(snapped(miles, 1))
	labelHR.text = str(snapped(current_miles_per_second, 0.1)) + " miles/second"
	labelLevel.text = str(current_level)
	labelEXP.text = str(snapped(exp_total, 1))
	labelGears.text = str(gears)
	curr_acceleration.text = "acceleration: " + str(acceleration) + " m/h"

func _process(delta):
	update_score(delta)
	update_score_ui()

func get_req_exp(level):
	return round(pow(level, 2) + level * 100 + 1500)

func level_up():
	current_level += 1
	exp_req = get_req_exp(current_level + 1)
	level_multiplier += 0.1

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
	match engine_level:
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

func upgrade_damage():
	match current_extra_damage:
		1:
			if miles >= 10000:
				current_extra_damage += 1
				miles -= 10000
				return true
			else:
				return false
		2:
			if miles >= 10000 * 10:
				current_extra_damage += 1
				miles -= 10000 * 10
				return true
			else:
				return false
				

var gear_basic_production = 0.1
var gears_owned = 0

func cost_gear():
	return round((4 * pow(1.07, gears_owned)))
 
func production_gear():
	return (gear_basic_production * gears_owned)
	
var curr_cost_gear = 0
func upgrade_gear():
	if miles >= cost_gear():
		curr_cost_gear = cost_gear()
		miles -= curr_cost_gear
		gears_owned += 1
		return true
	else:
		return false

var parts_owned = 0

func cost_parts():
	return round((4 * pow(1.05, parts_owned)))

var curr_cost_parts = 0
func upgrade_parts():
	if miles >= cost_parts():
		curr_cost_parts = cost_parts()
		miles -= curr_cost_parts
		parts_owned += 1
		acceleration += 1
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
	2: {
		"Name": "Bigger gears",
		"Des": "increases gear drop rate by 1"
		
		}
	
}


func _ready():
	for n in 100:
		print(get_drops(get_rarity()))

var drops = { "common"    : 1500, #materials
			  "rare"      : 750,  #more materials
			  "epic"      : 250,  #gears + materials
			  "legendary" : 50,   #lots of materials + gears
			  "skibidi"   : 5}    #car skin
			
var rng = RandomNumberGenerator.new()

var common_table= {"parts A" : 3000,
				   "parts B" : 2000,
				   "parts C" : 1000,
				   "parts A and B" : 800,
				   "parts A and C" : 600,
				   "parts B and C" : 400,
				   "parts A B and C" :100}
				
var rare_table= {  "x2 parts A" : 3000,
				   "x2 parts B" : 2000,
				   "x2 parts C" : 1000,
				   "x2 parts A and B" : 800,
				   "x2 parts A and C" : 600,
				   "x2 parts B and C" : 400,
				   "x2 parts A B and C" :100}
				
var epic_table = { "x4 parts A" : 2000,
				   "x4 parts B" : 1750,
				   "x4 parts C" :  1500,
				   "3 gears and x4 A": 1000,
				   "5 gears and x4 A and B" : 500,
				   "7 gears and x4 A and B and C" : 100,
}

var legendary_table = { "20 gears" : 2000,
				  "25 gears + x8 A" : 1000,
				  "30 gears + x8 A and B" : 750,
				  "35 gears + x8 A and B and C" : 500,
				  "100 gears" : 100}
				
var skibidi = "CARRRRR"


func get_rarity():
	rng.randomize()
	
	var sum = 0
	
	for n in drops:
		sum += drops[n]
	
	var item = rng.randi_range(0, sum)
	
	for n in drops:
		if item <= drops[n]:
			return n
		item -= drops[n]
		
func get_drops(n):
	rng.randomize()
	
	var sum = 0
	
	if n == "common":
		for o in common_table:
			sum += common_table[o]
		var item = rng.randi_range(0, sum)
		for o in common_table:
			if item <= common_table[o]:
				print("common")
				return o
			item -= common_table[o]
	elif n == "rare":
		for o in rare_table:
			sum += rare_table[o]
		var item = rng.randi_range(0, sum)
		for o in rare_table:
			if item <= rare_table[o]:
				print("rare")
				return o
	elif n == "epic":
		for o in epic_table:
			sum += epic_table[o]
		var item = rng.randi_range(0, sum)
		for o in epic_table:
			if item <= epic_table[o]:
				print("epic")
				return o
	elif n == "legendary":
		for o in legendary_table:
			sum += legendary_table[o]
		var item = rng.randi_range(0, sum)
		for o in legendary_table:
			if item <= legendary_table[o]:
				print("legendary")
				return o
				
	elif n == "skibidi":
		return skibidi
	else:
		print("failed")
		
