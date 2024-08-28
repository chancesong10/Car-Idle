extends AnimatedSprite2D

const explosion_animations = [
	"explosion_1",
	"explosion_6",
	"explosion_7",
]

func _ready():
	print("spawned explosion")
	var random_explosion_index = randi() % explosion_animations.size() 
	play(explosion_animations[random_explosion_index])

func _on_animation_finished():
	#print("freed explosion")
	queue_free()
