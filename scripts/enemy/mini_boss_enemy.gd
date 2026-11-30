extends CarEnemy

var missile_scene = preload("res://scenes/Weapons/missile.tscn")
@onready var timer = $Timer

func _ready():
	BASE_SPEED = 100
	velocity = Vector2(0, 200).normalized() * BASE_SPEED
	timer.base_wait_time = 1.0
	loot_table = ["glass"]

func _on_timer_timeout():
	# spawn missile (stop as soon as it's been destroyed, not after the death spin)
	if health > 0:
		var missile = missile_scene.instantiate()
		get_tree().root.add_child(missile)
		missile.global_position = global_position + Vector2(0, 50)
	
