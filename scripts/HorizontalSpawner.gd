extends "res://scripts/Spawner.gd"
@onready var game_manager = %GameManager
@onready var random_timer: Timer = $RandomTimer

@export var spawn_radius = 180.0

const carScenes = {
	"blue": preload("res://scenes/enemies/blue_enemy.tscn"),
	"white": preload("res://scenes/enemies/enemy.tscn"),
	"missile_truck": preload("res://scenes/enemies/mini_boss_enemy.tscn"),
	"truck": preload("res://scenes/enemies/truck_enemy.tscn")
}

func _ready():
	random_timer.start()
	

func selectNextSpawnling():
	var random_float = randf()
	if random_float < 0.5:
		next_enemy = carScenes["truck"]
	elif random_float < 0.9:
		next_enemy = carScenes["blue"]
	else:
		next_enemy = carScenes["missile_truck"]

func spawn():
	selectNextSpawnling()
	var random_x_offset = randf_range(-spawn_radius, spawn_radius)
	var spawnling = super.spawn()
	spawnling.global_position.x += random_x_offset
	spawnling.game_manager = game_manager
	return spawnling
