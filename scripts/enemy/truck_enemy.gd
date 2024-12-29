extends CarEnemy

func _ready():
	BASE_SPEED = 800
	BASE_ARMOR = 1
	velocity = Vector2(0, 200).normalized() * BASE_SPEED
	exp_gain = 200
	
