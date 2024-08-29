extends AnimatedSprite2D
@onready var game_manager = %GameManager

var speed = 0

const explosion_animations = [
	"explosion_1",
	#"explosion_2",
	#"explosion_3",
	"explosion_4",
	#"explosion_5",
	"explosion_6",
	"explosion_7",
]

func _ready():
	#print("spawned explosion")
	var random_explosion_index = randi() % explosion_animations.size() 
	match explosion_animations[random_explosion_index]:
		"explosion_1":
			scale = Vector2(1.0, 1.0)
		"explosion_2":
			scale = Vector2(0.5, 0.5)
		"explosion_4":
			position = Vector2(0, -16)
			scale = Vector2(0.594, 0.531)
		"explosion_5":
			position = Vector2(0, 2)
			scale = Vector2(0.313, 0.292)
		"explosion_6":
			scale = Vector2(0.917, 0.917)
		"explosion_7":
			scale = Vector2(1.1, 1.1)
			
	play(explosion_animations[random_explosion_index])

func _on_animation_finished():
	#print("freed explosion")
	queue_free()
