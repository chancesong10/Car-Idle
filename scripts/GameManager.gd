extends Node
@onready var label = $label
@onready var labelHR = $"Miles per hr"
@onready var labelLevel = $level
@onready var counter = int(speed)
@onready var level = 1
@onready var exp = 1
var score = 0
var speed = 1


func update_score():
	score += counter
	label.text = str(score)
	labelHR.text = str(counter) + " miles/second"
	labelLevel.text = str(level)
	exp += 1
	
	
func _process(delta):
	if Engine.get_process_frames() % 60 == 0:
		update_score()
	if exp == 10:
		level += 1
		exp = 0


	


