extends Area2D
class_name Explosion

var speed = 0
var max_speed
var in_place = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if not in_place:
		if speed > max_speed:
			speed = max_speed
		position.y += speed
		

func _on_body_entered(body):
	#print("body:", body)
	if body is BossEnemy:
		print("explosion damaging boss")
		body.take_damage(1)


func _on_explosion_animation_finished():
	queue_free()
