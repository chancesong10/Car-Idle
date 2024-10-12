extends Timer

@export var min_wait_time = 1
@export var max_wait_time = 2
@export var base_wait_time = 0.1

func _ready():
	if autostart:
		random_start()
		
func random_start():
	wait_time = base_wait_time
	#print("wait time: %s" % wait_time)
	start()

func _on_timeout() -> void:
	if not one_shot:
		random_start()
