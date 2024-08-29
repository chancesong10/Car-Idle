extends "res://scripts/enemy/enemy.gd"

func _ready():
	#velocity = Vector2(0, 200).normalized() * move_speed * 1.75
	move_speed = 800
	#push_force = 800
	velocity = Vector2(0, 200).normalized() * move_speed
