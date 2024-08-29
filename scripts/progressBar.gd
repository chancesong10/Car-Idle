extends ProgressBar

func intialize(current, maximum):
	max_value = maximum
	value = current
			
func animated_value(target):
	var tween = create_tween()
	tween.tween_property(self, "value", target, 0.5)


#func _ready() -> void:
	#await get_tree().create_timer(0.5).timeout
	#change_exp(50)

#func change_exp(eXp: int):
	#var tween = create_tween()
	#tween.tween_property(self, "value", value - (value - eXp), 0.3)


func _on_game_manager_exp_gained(growth_data):
	for line in growth_data:
		var target_exp = line[0]
		var max_exp = line[1]
		max_value = max_exp
		animated_value(target_exp)
		if abs(max_value-value) < 0.01:
			value = min_value
