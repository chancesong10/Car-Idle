extends "res://scripts/enemy/enemy.gd"
class_name BossMinionEnemy

var in_place_death = false
var death_scheduled = false

func death():
	if is_dying:
		return
	is_dying = true
	var explosion = death_explosion.instantiate()
	if in_place_death:
		explosion.in_place = true

	get_tree().root.add_child(explosion)
	explosion.speed = game_manager.current_miles_per_second
	explosion.max_speed = game_manager.MAX_SCROLL_SPEED
	explosion.global_position = global_position
	game_manager.gain_exp(100)
	game_manager.car_destroyed(1)
	queue_free()

func _physics_process(delta):
	var collision = move_and_collide(velocity * delta)

	if collision:
		velocity = velocity.bounce(collision.get_normal()) * 0.7
		var collider = collision.get_collider()
		if collider is CarEnemy:
			collider.velocity = -collision.get_normal() * push_force
		elif collider is BossEnemy:
			in_place_death = true
			death()
			return
		# First hit starts the countdown; later hits don't stack more timers.
		if not death_scheduled:
			death_scheduled = true
			schedule_death()
	rotation += rotation_speed * delta

	# The base class cleanup is overridden here, so free minions that leave the screen.
	if is_off_screen():
		queue_free()
