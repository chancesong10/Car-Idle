extends "res://scripts/Spawner.gd"
@onready var game_manager = %GameManager

@export var spawn_radius = 200

func _ready():
	spawn()

func spawn():
	var spawnling = super.spawn()
	var random_x_offset = randf_range(-spawn_radius, spawn_radius)
	spawnling.global_position.x += random_x_offset
	spawnling.game_manager = game_manager
	return spawnling
