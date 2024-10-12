extends Node2D
class_name Spawner

signal spawned(spawn)
	
@export var default_spawnling_scene: PackedScene
var next_enemy: PackedScene

func _ready():
	next_enemy = default_spawnling_scene

func spawn():
	var spawnling = next_enemy.instantiate()
	add_child(spawnling)
	#spawnling.set_as_top_level(true)
	spawnling.global_position = global_position
	
	emit_signal("spawned", spawnling)
	return spawnling
	
func _on_timer_timeout():
	spawn()
