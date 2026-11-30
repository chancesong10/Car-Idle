extends Area2D
class_name Explosion

var speed = 0
var max_speed
var in_place = false

func _process(delta):
	if not in_place:
		# speed is in pixels per frame at 60 fps; scale by delta so it doesn't
		# depend on the device's refresh rate.
		position.y += min(speed, max_speed) * delta * 60

func _on_body_entered(body):
	#print("body:", body)
	if body is BossEnemy:
		body.take_damage(1)


func _on_explosion_animation_finished():
	queue_free()
