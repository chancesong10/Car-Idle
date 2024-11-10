extends Area2D
class_name Missile

var speed = 10
var missile_damage = 50

func _process(delta):
	position.y += speed



func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.take_damage(missile_damage)
		queue_free()
