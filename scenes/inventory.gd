extends CanvasLayer


@onready var amount_glass: Label = $Panel/Panel/GridContainer/box1/amount
@onready var amount_metal: Label = $Panel/Panel/GridContainer/box2/amount
@onready var amount_wood: Label = $Panel/Panel/GridContainer/box3/amount

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	var inventory_main = LootManager.inventory
	amount_glass.text = str(inventory_main["glass"])
	amount_metal.text = str(inventory_main["metal"])
	amount_wood.text = str(inventory_main["wood"])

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
