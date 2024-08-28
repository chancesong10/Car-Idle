extends Sprite2D

var death_color = Color(0.8, 0.1, 0.1)

func death():
	create_tween().tween_property(self, "modulate", death_color, 1.0).set_trans(Tween.TRANS_LINEAR).set_ease(Tween.EASE_IN_OUT)
