extends CharacterBody2D

class_name CarEnemy

@onready var sprite_2d = $Sprite2D

@export var move_speed = 500
var push_force = 500
#@onready var enemy = $"."

var game_manager
var death_explosion = preload("res://scenes/explosions/explosion.tscn")
var rotation_speed = 0

func _ready():
	velocity = Vector2(0, 200).normalized() * move_speed

func death():
	var explosion = death_explosion.instantiate()
	get_tree().root.add_child(explosion)
	explosion.speed = game_manager.total_miles_per_second
	explosion.max_speed = game_manager.max_scroll_speed
	explosion.global_position = global_position
	game_manager.gain_exp(100)
	game_manager.car_destroyed(1)
	queue_free()

func death_animation():
	sprite_2d.death()
	rotation_speed = randf_range(-20, 20)

func _physics_process(delta):
	var collision = move_and_collide(velocity * delta)
		
	if collision: 
		#print("collided")
		death_animation()
		velocity = velocity.bounce(collision.get_normal()) * 0.7
		var collider = collision.get_collider()
		if collider is CarEnemy:
			#print("applying push")
			collider.velocity = -collision.get_normal() * push_force
		
		await get_tree().create_timer(1).timeout
		death()
	rotation += rotation_speed * delta

	
#func _on_body_entered(body):	

