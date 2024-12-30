extends CarEnemy

func _ready():
	BASE_SPEED = 800
	velocity = Vector2(0, 200).normalized() * BASE_SPEED
	loot_table = ["metal"]

#func get_drops(rarity):
	#
	#return loot_table[0]
	
