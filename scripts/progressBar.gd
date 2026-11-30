extends ProgressBar

# exp_gained fires every frame, so keep a single tween and restart it instead of
# stacking a new tween per frame (which left dozens fighting over `value`).
var _tween: Tween

func intialize(current, maximum):
	max_value = maximum
	value = current

func _on_game_manager_exp_gained(growth_data):
	# growth_data is a list of [exp, exp_required]; every entry except the last is a
	# level that was just completed, the last one is progress into the current level.
	var leveled_up = growth_data.size() > 1
	var current = growth_data[-1]
	max_value = current[1]
	if leveled_up:
		value = min_value
	if _tween:
		_tween.kill()
	_tween = create_tween()
	_tween.tween_property(self, "value", current[0], 0.5)
