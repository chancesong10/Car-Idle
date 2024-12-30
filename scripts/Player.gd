extends CharacterBody2D
class_name Player

#@onready var joystick = $"../Joystick"
@onready var joystick = $Joystick
@onready var sprite2d = $Sprite2D
@onready var game_manager: GameManager = %GameManager
@onready var timer: Timer = $Timer

var SPEED = 3000.0
var push_force = 500.0
var health = 100
var respawning = false
@export var armor = 0

var death_explosion = preload("res://scenes/explosions/explosion.tscn")

func _physics_process(delta):
	var direction = joystick.posVector
	
	if direction:
		velocity = direction * SPEED
	else:
		velocity = Vector2(0,0)

	var collision = move_and_collide(velocity * delta)
	# move_and_slide()
	if collision:
		var collider = collision.get_collider()
		if collider is CarEnemy:
			#print(str(collider.BASE_ARMOR) + " vs " + str(armor))
			if collider.BASE_ARMOR <= armor:
				collider.velocity = -collision.get_normal() * push_force
				collider.take_damage(collider.MAX_HEALTH)
			else:
				death()

func death():
	if not respawning:
		respawning = true
		set_process(false)
		set_physics_process(false)
		$CollisionShape2D.disabled = true
		var explosion = death_explosion.instantiate()
		get_tree().root.add_child(explosion)
		explosion.speed = game_manager.current_miles_per_second / 10
		explosion.max_speed = game_manager.MAX_SCROLL_SPEED
		explosion.global_position = global_position
		sprite2d.respawning()
		game_manager.current_miles_per_second = 0
		$Timer.start(1) 
	#HitStopManager.hit_stop_short()

func _on_timer_timeout() -> void:
	respawn()

func respawn():
	set_process(true)
	set_physics_process(true)
	$CollisionShape2D.disabled = false
	respawning = false
	

func take_damage(damage_amount: int):
	health -= clamp(damage_amount - armor, 0, INF)
	sprite2d.damage()
	print("health is now ", health)
