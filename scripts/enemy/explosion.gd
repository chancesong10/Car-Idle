extends Area2D

var speed = 0
var max_speed

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if speed > max_speed:
		speed = max_speed
	position.y += speed
