extends Area2D

@export var move_speed = 300

func _process(delta):
	position.y += move_speed * delta

func _on_body_entered(body):
	queue_free()
