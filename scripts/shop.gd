extends CanvasLayer


@onready var game_manager = %GameManager
@onready var label_item = $Panel/Control/item
@onready var label_description = $Panel/Control/description
@onready var label_price = $Panel/Control/price
@onready var title: Label = $Panel/Control/title




var engine_multiplier : int = 2
var currItem := 0
var select := 0
var price_engine := 1000
var price_damage := 10000

func _ready():
	switch_item(currItem)
	get_node("Panel/Control/engine").play("engine")


func switch_item(select) -> void :
	for i in range(game_manager.upgrades.size()):
		if select == i:
			currItem = select
			print("current item:" + str(currItem))
			currItem = select
			if currItem == 0:
				update_engine()
				get_node("Panel/Control/engine").play("engine")
				get_node("Panel/Control/explosive_bumper").play("nothing")
			elif currItem == 1:
				update_damage()
				get_node("Panel/Control/engine").play("nothing")
				get_node("Panel/Control/explosive_bumper").play("explosive_bumper")
			


			
func _process(delta):
	pass

var open = false
func _on_open_shop_pressed():
	if open == false:
		get_node("Anim").play("move")
		open = true
	else: 
		get_node("Anim").play("move_away")
		open = false

func _on_close_pressed():
	if open == true:
		get_node("Anim").play("move_away")
		open = false
	print("extra damage:" + str(game_manager.extra_damage))
	

func update_engine():
	label_item.text = "V" + str(game_manager.engine_type) + " Engine"
	label_description.text = "x2 Miles/Second"
	label_price.text = str(price_engine) + " M"

func update_damage():
	label_item.text = "explosive bumpers"
	label_description.text = "+1 damage"
	label_price.text = str(price_damage) + " M"

func _on_purchase_pressed():
	if currItem == 0 and game_manager.upgrade_engine():
		game_manager.engine_type += 1
		price_engine = price_engine * 20
		update_engine()
	elif currItem == 1 and game_manager.upgrade_damage():
		game_manager.extra_damage += 1
		print("damage +1")
		update_damage()
	else:
		print("not enough miles")

func _on_next_pressed():
	switch_item(currItem+1)


func _on_prev_pressed():
	switch_item(currItem-1)
