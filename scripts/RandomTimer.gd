extends Timer

@export var min_wait_time = 1
@export var max_wait_time = 2

func _ready():
	if autostart:
		random_start()
		
func random_start():
	wait_time = randf_range(min_wait_time, max_wait_time)
	#print("wait time: %s" % wait_time)
	start()

func _on_timeout() -> void:
	paused = true
	#if not one_shot:
		#random_start()

func _on_game_manager_boss_defeated():
	paused = false

func _on_game_manager_spawn_boss(boss_number):
	paused = true
