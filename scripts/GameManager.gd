extends Node
class_name GameManager

signal spawn_boss(boss_number)
signal boss_defeated()

@onready var labelEXP = $exp
@onready var labelLevel = $ProgressBar/level
@onready var label = $VBoxContainer/label
@onready var labelHR = $"VBoxContainer/Miles per hr"

signal exp_gained(growth_data)
var level_multiply = 1
var current_level = 1
var player_exp = 1
var score = 0
var base_miles_per_second = 5
var max_scroll_speed = 30
var exp_total = 0
var exp_req = get_req_exp(current_level + 1)
var total_miles_per_second = 0

var current_boss = 0
var boss_fight_active = false

func update_current_boss():
	current_boss += 1
	boss_fight_active = true
	emit_signal("spawn_boss", current_boss)

func update_score(delta):
	if boss_fight_active == false:
		total_miles_per_second = base_miles_per_second * level_multiply
		score += delta * total_miles_per_second
		gain_exp(total_miles_per_second * delta)
		
		# boss fight triggers
		if total_miles_per_second >= 10 and current_boss == 0:
			update_current_boss()
		#if total_miles_per_second >= 30 and current_boss == 1:
			#pass
		
func update_score_ui():
	label.text = str(snapped(score, 1))
	labelHR.text = str(total_miles_per_second) + " miles/second"
	labelLevel.text = str(current_level)
	labelEXP.text = str(snapped(exp_total, 1))

func _process(delta):
	update_score(delta)
	update_score_ui()

func get_req_exp(level):
	return round(pow(level, 2) + level * 100 + 100)

func level_up():
		current_level += 1
		exp_req = get_req_exp(current_level + 1)
		level_multiply += 0.5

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

func stop_boss_fight():
	emit_signal("boss_defeated")
	boss_fight_active = false
