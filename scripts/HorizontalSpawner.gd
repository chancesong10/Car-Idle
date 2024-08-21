extends "res://scripts/Spawner.gd"

@export var spawn_radius = 200

func _ready():
	spawn()

func spawn():
	var spawnling = super.spawn()
	var random_x_offset = randf_range(-spawn_radius, spawn_radius)
	spawnling.global_position.x += random_x_offset
	return spawnling
