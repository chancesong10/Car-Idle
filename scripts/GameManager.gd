extends Node
@onready var label = $label
@onready var labelHR = $"Miles per hr"
@onready var labelLevel = $level

var level = 1
var player_exp = 1
var score = 0
var miles_per_second = 2437923

func add_exp(value):
	print("added %s exp" % value)
	player_exp += value

func update_score(delta):
	score += miles_per_second * delta
	player_exp += 1
	
func update_score_ui():
	label.text = str(snapped(score, 1))
	labelHR.text = str(miles_per_second) + " miles/second"
	labelLevel.text = str(player_exp)

func _process(delta):
	update_score(delta)
	#if Engine.get_process_frames() % 10 == 0:
	update_score_ui()
	#if player_exp == 10:
		#level += 1
		#player_exp = 0


	


