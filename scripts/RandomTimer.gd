extends Timer

@export var min_wait_time = 0.5
@export var max_wait_time = 7

func _ready():
	if autostart:
		random_start()
		
func random_start():
	wait_time = randf_range(min_wait_time, max_wait_time)
	print("wait time: %s" % wait_time)
	start()

func _on_timeout() -> void:
	print("hi")
	if not one_shot:
		random_start()
