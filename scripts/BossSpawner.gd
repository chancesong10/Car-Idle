extends "res://scripts/Spawner.gd"
@onready var game_manager = %GameManager
@export var spawn_radius = 180.0

var boss_space = 85.0

signal boss_ready()

var current_boss_number
var random_x_offset
#const bossScenesDict = {
	#"garbage_truck": preload("res://scenes/enemies/boss_enemy.tscn")
#}
const bossScenes = [
	preload("res://scenes/enemies/boss_enemy.tscn")
]

const bossMinionScenes = [
	[preload("res://scenes/enemies/boss_minion_enemy.tscn")]
]

func _on_game_manager_spawn_boss(boss_number):
	await get_tree().create_timer(3.0).timeout
	current_boss_number = boss_number
	var spawnling = bossScenes[boss_number - 1].instantiate()
	add_child(spawnling)
	spawnling.game_manager = game_manager
	spawnling.set_as_top_level(true)
	spawnling.global_position = global_position
	emit_signal("boss_ready")
	print("boss ready")
	return spawnling

func spawn_minion():
	#print("spawning minion")
	var random_enemy_index = randi() % bossMinionScenes[current_boss_number - 1].size() 
	next_enemy = bossMinionScenes[current_boss_number - 1][random_enemy_index]
	var range_selector = randi() % 2 
	
	if range_selector == 0:
		random_x_offset = randf_range(boss_space, spawn_radius)
	else:
		random_x_offset = randf_range(-spawn_radius, -boss_space)
	var spawnling = super.spawn()
	spawnling.global_position.x += random_x_offset
	spawnling.game_manager = game_manager
	return spawnling

func _on_boss_random_timer_timeout():
	spawn_minion()


func _on_enemy_spawner_spawned(spawn):
	pass # Replace with function body.
