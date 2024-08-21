extends Node

@onready var label = $Label
var score = 0
var speed = 2

func update_score():
	score += 1
	label.text = str(score)

func _process(delta):
	if Engine.get_process_frames() % 100 == 0:
		update_score()
