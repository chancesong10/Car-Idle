extends CharacterBody2D
class_name Player
signal player_death()

@onready var sprite2d = $Sprite2D
@onready var game_manager: GameManager = %GameManager
@onready var timer: Timer = $Timer

const MAX_HEALTH = 100

var SPEED = 1500.0
var push_force = 500.0
var health = MAX_HEALTH
var respawning = false
var is_dying = false
@export var armor = 0
var tolerance = 10.0
var death_explosion = preload("res://scenes/explosions/explosion.tscn")
var sticky = false

const STICK_DISTANCE = 70.0

func _physics_process(delta):
	var mouse_pos = get_global_mouse_position()
	if Input.is_action_just_released("screen_pressed"):
		sticky = false
	if Input.is_action_pressed("screen_pressed"):
		if global_position.distance_to(mouse_pos) > STICK_DISTANCE and not sticky:
			# Far from the finger: drive toward it at full speed.
			velocity = (mouse_pos - global_position).normalized() * SPEED
		else:
			# Close enough: follow the finger exactly. Moving there with
			# move_and_collide (instead of setting global_position) keeps the car
			# inside the road boundaries and still registers collisions.
			sticky = true
			# (delta is 0 while HitStopManager freezes time.)
			velocity = (mouse_pos - global_position) / delta if delta > 0 else Vector2.ZERO
	else:
		velocity = Vector2.ZERO
	var collision = move_and_collide(velocity * delta)
	# move_and_slide()
	if collision and not respawning and not is_dying:
		var collider = collision.get_collider()
		if collider is CarEnemy:
			#print(str(collider.BASE_ARMOR) + " vs " + str(armor))
			if collider.BASE_ARMOR <= armor:
				collider.velocity = -collision.get_normal() * push_force
				collider.take_damage(collider.MAX_HEALTH)
			else:
				death()

func death():
	if not respawning and not is_dying:
		respawning = true
		is_dying = true

		set_process(false)
		set_physics_process(false)
		
		# Defer these actions until after the physics cycle
		call_deferred("_deferred_death")

func _deferred_death():
	$CollisionShape2D.disabled = true
	var explosion = death_explosion.instantiate()
	get_tree().root.add_child(explosion)
	explosion.speed = game_manager.current_miles_per_second / 10
	explosion.max_speed = game_manager.MAX_SCROLL_SPEED
	explosion.global_position = global_position
	sprite2d.respawning()
	game_manager.current_miles_per_second = 0
	$Timer.start(1)

func _on_timer_timeout() -> void:
	if respawning and is_dying:
		respawn()

func respawn():
	set_process(true)
	set_physics_process(true)
	$CollisionShape2D.disabled = false
	health = MAX_HEALTH
	respawning = false
	is_dying = false
	

func take_damage(damage_amount: int):
	if not is_dying and not respawning:
		#health -= clamp(damage_amount - armor, 0, INF)
		health -= damage_amount
		sprite2d.damage()
		if health <= 0:
			death()
