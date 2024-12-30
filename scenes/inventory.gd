extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

var open = false

func _on_close_pressed():
		if open == true:
			get_node("Panel/Anim").play("move out")
			open = false

func _on_button_pressed():
	if open == false:
		get_node("Panel/Anim").play("move in")
		open = true
	else: 
		get_node("Panel/Anim").play("move out")
		open = false
