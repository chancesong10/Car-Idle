extends CharacterBody2D

class_name CarEnemy
signal car_exited_lane(lane_index)

@onready var sprite_2d = $Sprite2D

@export var BASE_SPEED = 500
@export var exp_gain = 100
@export var MAX_HEALTH = 100
@export var BASE_ARMOR = 0
var push_force = 500
#@onready var enemy = $"."

var game_manager
var death_explosion = preload("res://scenes/explosions/explosion.tscn")
var rotation_speed = 0
var health = 100
var armor = 0
var lane_index = -1
var is_dying = false
#var enemy_type = "ENEMY_BASE"

func _ready():
	velocity = Vector2(0, 200).normalized() * BASE_SPEED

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
	var drops = get_drops(rarity)
	LootManager.add_to_inventory(drops)
	print(LootManager.inventory)
	#HitStopManager.hit_stop_short()
	car_exited_lane.emit()
	queue_free()

var loot_table = ["wood"]

func get_drops(rarity):
	return loot_table[0]
	

func death_animation():
	sprite_2d.death()
	rotation_speed = randf_range(-20, 20)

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
				#print("applying push")
				collider.take_damage(MAX_HEALTH)
				collider.velocity = -collision.get_normal() * push_force
	rotation += rotation_speed * delta
	
	if position.y > get_viewport_rect().size.y + 100: 
		car_exited_lane.emit() # Emit the signal with the lane index
		queue_free()

func take_damage(damage: int):
	health -= damage
	if health <= 0:
		death_animation()
		await get_tree().create_timer(1).timeout
		death()
