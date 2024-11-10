extends CharacterBody2D
class_name Player

#@onready var joystick = $"../Joystick"
@onready var joystick = $Joystick
@onready var sprite2d = $Sprite2D

var SPEED = 3000.0
var push_force = 500.0
var health = 100
@export var armor = 0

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
		print("collision detected by Player")
		if collider is CarEnemy:
			#print("applying push")
			collider.velocity = -collision.get_normal() * push_force
			if collider.BASE_ARMOR <= armor:
				collider.take_damage(collider.MAX_HEALTH)

func take_damage(damage_amount: int):
	health -= clamp(damage_amount - armor, 0, INF)
	sprite2d.damage()
	print("health is now ", health)
