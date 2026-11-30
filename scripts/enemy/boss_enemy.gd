extends CharacterBody2D
class_name BossEnemy

var BASE_SPEED = 200
var target_position

var shake_amplitude = 1
var shake_speed = 80
var shake_timer = 0.0
var max_health: int = 3
var current_health: int = 3
@onready var sprite2d = $Sprite2D
var game_manager: GameManager
var is_dead = false


var death_explosion = load("res://scenes/explosions/boss_explosion.tscn")

func _ready():
	target_position = Vector2(0, -280)
	current_health = max_health
	
func _physics_process(delta):
	var distance_to_target = global_position.distance_to(target_position)

	if distance_to_target > 10:
		position = position.move_toward(target_position, BASE_SPEED * delta)
	else:
		velocity = Vector2.ZERO
		
	# Shake effect
	shake_timer += delta * shake_speed
	var shake_offset = Vector2(0, sin(shake_timer) * shake_amplitude)
	position += shake_offset

func take_damage(damage: int):
	if is_dead:
		return
	sprite2d.damage()
	current_health -= damage 
	check_death()

func check_death():
	if current_health <= 0:
		death()
		
func death():
	# Several explosions can hit in the same frame; only reward the kill once.
	if is_dead:
		return
	is_dead = true
	var explosion = death_explosion.instantiate()
	explosion.in_place = true
	explosion.scale *= 2
	explosion.max_speed = game_manager.MAX_SCROLL_SPEED
	get_tree().root.add_child(explosion)
	
	explosion.global_position = global_position
	game_manager.stop_boss_fight()
	game_manager.gain_exp(2000)
	game_manager.gain_gears(3)
	queue_free()
	
