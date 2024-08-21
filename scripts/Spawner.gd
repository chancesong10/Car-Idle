extends Node2D

signal spawned(spawn)

@export var spawnling_scene: PackedScene

#const carProbabilities = {
	#"blue": ,
	#"white": 10
#}

const carScenes = {
	"blue": preload("res://scenes/enemies/blue_enemy.tscn"),
	"white": preload("res://scenes/enemies/enemy.tscn")
}

		

func spawn():
	var random_float = randf()
	if random_float < 0.8:
		spawnling_scene = carScenes["white"]
	else:
		spawnling_scene = carScenes["blue"]
		
	var spawnling = spawnling_scene.instantiate()
	add_child(spawnling)
	#spawnling.set_as_top_level(true)
	spawnling.global_position = global_position
	
	emit_signal("spawned", spawnling)
	return spawnling
	
func _on_timer_timeout():
	spawn()
