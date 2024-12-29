extends CarEnemy

func _ready():
	BASE_SPEED = 800
	velocity = Vector2(0, 200).normalized() * BASE_SPEED
	
