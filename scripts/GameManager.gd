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
		# max_miles_per_second already includes every multiplier, so the speed shown
		# on screen is exactly the rate miles are earned at.
		max_miles_per_second = (base_miles_per_second + production_gear()) * level_multiplier * engine_multiplier
		current_miles_per_second = min(current_miles_per_second + acceleration * delta, max_miles_per_second)
		var distance = delta * current_miles_per_second
		miles += distance
		total_miles += distance
		gain_exp(max_miles_per_second * delta)

		# boss fight triggers
		if current_miles_per_second >= 10000000 and current_boss == 0:
			update_current_boss()

func update_score_ui():
	label.text = str(snapped(miles, 1))
	labelHR.text = str(snapped(current_miles_per_second, 0.1)) + " miles/second"
	labelLevel.text = str(current_level)
	labelEXP.text = str(snapped(exp_total, 1))
	labelGears.text = str(gears)
	curr_acceleration.text = "acceleration: " + str(snapped(acceleration, 0.1)) + " m/h"

func _process(delta):
	update_score(delta)
	update_score_ui()

func get_req_exp(level):
	return round(pow(level, 2) + level * 100 + 1500)

func level_up():
	current_level += 1
	exp_req = get_req_exp(current_level + 1)
	# snapped() avoids float drift like 1.2000000000000002
	level_multiplier = snapped(level_multiplier + 0.1, 0.01)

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
	
# --- special shop upgrades -------------------------------------------------
# Costs live here (not in the shop UI) so the price shown and the price charged
# can never disagree.

const MAX_ENGINE_LEVEL = 4      # engine starts at V1; three upgrades available
const MAX_EXTRA_DAMAGE = 2

func engine_maxed() -> bool:
	return engine_level >= MAX_ENGINE_LEVEL

func engine_cost() -> int:
	# 1,000 -> 20,000 -> 400,000
	return 1000 * int(pow(20, engine_level - 1))

func upgrade_engine() -> bool:
	if engine_maxed() or miles < engine_cost():
		return false
	miles -= engine_cost()
	engine_level += 1
	engine_multiplier *= 2
	return true

func damage_maxed() -> bool:
	return extra_damage >= MAX_EXTRA_DAMAGE

func damage_cost() -> int:
	# 10,000 -> 100,000
	return 10000 * int(pow(10, extra_damage))

func upgrade_damage() -> bool:
	if damage_maxed() or miles < damage_cost():
		return false
	miles -= damage_cost()
	extra_damage += 1
	return true

var gear_basic_production = 0.1
var gears_owned = 0

func cost_gear():
	return round(4 * pow(1.07, gears_owned))

func production_gear():
	return (gear_basic_production * gears_owned)
	
var parts_acceleration_bonus = 0.2

func upgrade_gear() -> bool:
	if miles >= cost_gear():
		miles -= cost_gear()
		gears_owned += 1
		return true
	else:
		return false

var parts_owned = 0

func cost_parts():
	return round(4 * pow(1.05, parts_owned))

func upgrade_parts() -> bool:
	if miles >= cost_parts():
		miles -= cost_parts()
		parts_owned += 1
		acceleration += parts_acceleration_bonus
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
