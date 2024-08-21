extends Area2D

@export var move_speed = 500

var game_manager

func _process(delta):
	position.y += move_speed * delta
	
func _on_body_entered(body):
	game_manager.add_exp(1000)
	queue_free()
