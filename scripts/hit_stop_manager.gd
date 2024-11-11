extends Node

@export var STOP_TIME = 0.05

func hit_stop_short():
	Engine.time_scale = 0
	await get_tree().create_timer(STOP_TIME, true, false, true).timeout
	Engine.time_scale = 1
