extends Area2D

@export var move_speed = 500
#@onready var enemy = $"."

var game_manager
var death_explosion = preload("res://scenes/explosion.tscn")

func _process(delta):
	position.y += move_speed * delta
	
func _on_body_entered(body):
	var explosion = death_explosion.instantiate()
	get_tree().root.add_child(explosion)
	#explosion.car = enemy
	explosion.global_position = global_position
	#explosion.set_as_top_level(true)
	game_manager.add_exp(1000)
	queue_free()
