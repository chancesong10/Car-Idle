extends "res://scripts/enemy.gd"

func _ready():
	velocity = Vector2(0, 200).normalized() * move_speed * 1.5
