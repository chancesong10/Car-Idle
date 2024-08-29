extends Area2D

var speed = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if speed > 18:
		speed = 18
	position.y += speed
