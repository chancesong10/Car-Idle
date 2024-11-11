extends Sprite2D

var original_color = Color.WHITE
var damage_color = Color.TRANSPARENT
var death_color = Color(0.8, 0.1, 0.1)

#func death():
	#create_tween().tween_property(self, "modulate", death_color, 1.0).set_trans(Tween.TRANS_LINEAR).set_ease(Tween.EASE_IN_OUT)
func respawning():
	var tween = create_tween()  
	for i in 10:
		# transition to damage color
		tween.tween_property(self, "modulate", damage_color, 0.05) \
				.set_trans(Tween.TRANS_LINEAR) \
				.set_ease(Tween.EASE_IN)

		# transition back to original color
		tween.tween_property(self, "modulate", original_color, 0.05) \
				.set_trans(Tween.TRANS_LINEAR) \
				.set_ease(Tween.EASE_OUT)

func damage():
	var tween = create_tween()  
	
	#HitStopManager.hit_stop_short()
	
	for i in 5:
		# transition to damage color
		tween.tween_property(self, "modulate", damage_color, 0.05) \
				.set_trans(Tween.TRANS_LINEAR) \
				.set_ease(Tween.EASE_IN)

		# transition back to original color
		tween.tween_property(self, "modulate", original_color, 0.1) \
				.set_trans(Tween.TRANS_LINEAR) \
				.set_ease(Tween.EASE_OUT)
