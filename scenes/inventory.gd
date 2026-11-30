extends CanvasLayer

@onready var amount_glass: Label = $Panel/Panel/GridContainer/box1/amount
@onready var amount_metal: Label = $Panel/Panel/GridContainer/box2/amount
@onready var amount_wood: Label = $Panel/Panel/GridContainer/box3/amount

var open = false

func _ready():
	# Refresh only when loot actually changes instead of every frame.
	LootManager.inventory_changed.connect(update_labels)
	update_labels()

func update_labels():
	var inventory_main = LootManager.inventory
	amount_glass.text = str(inventory_main["glass"])
	amount_metal.text = str(inventory_main["metal"])
	amount_wood.text = str(inventory_main["wood"])

func _on_close_pressed():
	if open:
		get_node("Panel/Anim").play("move out")
		open = false

func _on_button_pressed():
	if open:
		get_node("Panel/Anim").play("move out")
		open = false
	else:
		get_node("Panel/Anim").play("move in")
		open = true
