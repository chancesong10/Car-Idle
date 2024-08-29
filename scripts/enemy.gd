extends CharacterBody2D
@onready var sprite_2d = $Sprite2D

@export var move_speed = 500
#@onready var enemy = $"."

var game_manager
var death_explosion = preload("res://scenes/explosion.tscn")

#func _process(delta):
	#position.y += move_speed * delta

func _ready():
	velocity = Vector2(0, 200).normalized() * move_speed

func _physics_process(delta):
	var collision = move_and_collide(velocity * delta)
	if collision: 
		print("collided")
		sprite_2d.death()
		velocity = velocity.bounce(collision.get_normal())
		await get_tree().create_timer(1).timeout
		var explosion = death_explosion.instantiate()
		get_tree().root.add_child(explosion)
		#explosion.car = enemy
		explosion.global_position = global_position
		#explosion.set_as_top_level(true)
		game_manager.gain_exp(1000)

		queue_free()
	
#func _on_body_entered(body):	

