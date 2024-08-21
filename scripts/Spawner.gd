extends Node2D

signal spawned(spawn)

@export var spawnling_scene: PackedScene

func spawn():
	var spawnling = spawnling_scene.instantiate()
	add_child(spawnling)
	#spawnling.set_as_top_level(true)
	spawnling.global_position = global_position
	
	emit_signal("spawned", spawnling)
	return spawnling
	
func _on_timer_timeout():
	spawn()
