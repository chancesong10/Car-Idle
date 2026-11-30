extends Area2D
class_name Missile

# Speeds are in pixels per frame at 60 fps (the values the game was tuned with);
# multiplying by delta * 60 keeps them the same on 30/90/120 Hz screens.
var speed = 10
var missile_damage = 50
const DESPAWN_Y = 700 # just below the bottom of the screen

func _process(delta):
	position.y += speed * delta * 60
	# Missiles that miss would otherwise fly forever and pile up.
	if global_position.y > DESPAWN_Y:
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.take_damage(missile_damage)
		queue_free()
