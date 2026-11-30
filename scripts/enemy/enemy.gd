extends CharacterBody2D

class_name CarEnemy
# Emitted exactly once when this car stops occupying its lane (destroyed or
# drove off screen). The spawner binds the lane index when connecting.
signal car_exited_lane

@onready var sprite_2d = $Sprite2D

@export var BASE_SPEED = 500
@export var exp_gain = 100
@export var MAX_HEALTH = 100
@export var BASE_ARMOR = 0
const DEATH_ANIMATION_TIME = 1.0
const DESPAWN_MARGIN = 100

var push_force = 500

var game_manager
var death_explosion = preload("res://scenes/explosions/explosion.tscn")
var rotation_speed = 0
var health = 100
var armor = 0
var lane_index = -1
var is_dying = false
var _left_lane = false
var loot_table = ["wood"]

func _ready():
	velocity = Vector2.DOWN * BASE_SPEED

func death():
	if is_dying:
		return
	is_dying = true
	var explosion = death_explosion.instantiate()
	get_tree().root.add_child(explosion)
	explosion.speed = game_manager.current_miles_per_second / 10
	explosion.max_speed = game_manager.MAX_SCROLL_SPEED
	explosion.global_position = global_position
	game_manager.gain_exp(exp_gain)
	game_manager.car_destroyed(1)
	var rarity = LootManager.get_rarity()
	LootManager.add_to_inventory(get_drops(rarity))
	leave_lane()
	queue_free()

func leave_lane():
	if not _left_lane:
		_left_lane = true
		car_exited_lane.emit()

func get_drops(_rarity):
	return loot_table[0]

func death_animation():
	sprite_2d.death()
	rotation_speed = randf_range(-20, 20)

# Spin for a moment, then explode. Connecting to the timer (instead of `await`)
# means nothing runs if the car is freed first, e.g. it drifted off screen.
func schedule_death():
	death_animation()
	get_tree().create_timer(DEATH_ANIMATION_TIME).timeout.connect(death)

func is_off_screen() -> bool:
	return position.y > get_viewport_rect().size.y + DESPAWN_MARGIN

func _physics_process(delta):
	var collision = move_and_collide(velocity * delta)

	if collision:
		var collider = collision.get_collider()
		if collider is Player:
			if BASE_ARMOR <= collider.armor:
				velocity = collision.get_normal() * push_force
				take_damage(MAX_HEALTH)
			else:
				collider.death()
		else:
			velocity = velocity.bounce(collision.get_normal()) * 0.7
			if collider is CarEnemy:
				collider.take_damage(MAX_HEALTH)
				collider.velocity = -collision.get_normal() * push_force
	rotation += rotation_speed * delta

	if is_off_screen():
		leave_lane()
		queue_free()

func take_damage(damage: int):
	# Already on the way out; don't restart the death animation or timer.
	if health <= 0:
		return
	health -= damage
	if health <= 0:
		schedule_death()
