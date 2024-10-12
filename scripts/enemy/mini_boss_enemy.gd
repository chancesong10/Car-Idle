extends CarEnemy

var missile_scene = preload("res://scenes/Weapons/missile.tscn")
@onready var timer = $Timer
var alive = true

func _ready():
	move_speed = 100
	velocity = Vector2(0, 200).normalized() * move_speed
	timer.base_wait_time = 1.0

func _on_timer_timeout():
	# spawn missile
	if alive:
		var missile = missile_scene.instantiate()
		get_tree().root.add_child(missile)
		missile.global_position = global_position + Vector2(0, 50)

func death():
	alive = false
	super.death()
