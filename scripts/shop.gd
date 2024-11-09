extends CanvasLayer


@onready var game_manager = %GameManager
@onready var label_item = $Panel/Control/item
@onready var label_description = $Panel/Control/description
@onready var label_price = $Panel/Control/price
@onready var title: Label = $Panel/Control/title
@onready var purchase: Button = $Panel/Control/purchase
@onready var next: Button = $Panel/Control/next
@onready var prev: Button = $Panel/Control/prev
@onready var magic: Button = $Panel/Control/HBoxContainer/magic
@onready var briefcase_upgrades: ScrollContainer = $Panel/Control/briefcaseUpgrades
@onready var gear: Sprite2D = $Panel/Control/gear
@onready var engine: Sprite2D = $Panel/Control/engine
@onready var bumper: Sprite2D = $Panel/Control/bumper




var engine_multiplier : int = 2
var currItem := 0
var select := 0
var price_engine := 1000
var price_damage := 10000
var currShop := 0

func _ready():
	switch_shop(currShop)


func switch_item_special_shop(select) -> void :
	title.text = "special shop"
	purchase.visible = true
	next.visible = true
	prev.visible = true
	briefcase_upgrades.visible = false
	for i in range(game_manager.upgrades.size()):
		if select == i:
			currItem = select
			print("current item:" + str(currItem))
			match currItem:
				0:
					update_engine_text()
					engine.visible = true
					bumper.visible = false
					gear.visible = false
				1:
					update_damage_text()
					bumper.visible = true
					engine.visible = false
					gear.visible = false
				2:
					update_gear_text()
					gear.visible = true
					engine.visible = false
					bumper.visible = false
					

func update_gear_text():
	label_item.text = "bigger gears"
	label_description.text = "increases gear drop rate"
	label_price.text = str(price_engine) + " M"
	
func switch_shop(sel) -> void:
	print("current shop" + str(currShop))
	match currShop:
		0: #UPGRADE SHOP
			upgrades()
		1: #SPECIAL SHOP
			switch_item_special_shop(currItem)
		2:
			magic_shop()

func magic_shop():
	title.text = "magic shop"
	empty_out_button_and_text()
	briefcase_upgrades.visible = false
	
			
func upgrades():
	briefcase_upgrades.visible = true
	title.text = "upgrades shop"
	empty_out_button_and_text()

func empty_out_button_and_text():
	engine.visible = false
	bumper.visible = false
	label_item.text = ""
	label_description.text = ""
	label_price.text = ""
	purchase.visible = false
	next.visible = false
	prev.visible = false
	gear.visible = false

	
func _process(delta):
	pass

var open = false
func _on_open_shop_pressed():
	if open == false:
		get_node("Anim").play("move")
		open = true
		switch_shop(currShop)
	else: 
		get_node("Anim").play("move_away")
		open = false

func _on_close_pressed():
	if open == true:
		get_node("Anim").play("move_away")
		open = false
	print("extra damage:" + str(game_manager.extra_damage))
	

func update_engine_text():
	label_item.text = "V" + str(game_manager.engine_type) + " Engine"
	label_description.text = "x2 Miles/Second"
	label_price.text = str(price_engine) + " M"

func update_damage_text():
	label_item.text = "explosive bumpers"
	label_description.text = "+1 damage"
	label_price.text = str(price_damage) + " M"

func _on_purchase_pressed():
	if currItem == 0 and game_manager.upgrade_engine():
		game_manager.engine_type += 1
		price_engine = price_engine * 20
		update_engine_text()
	elif currItem == 1 and game_manager.upgrade_damage():
		game_manager.extra_damage += 1
		print("damage +1")
		update_damage_text()
	else:
		print("not enough miles")

func _on_next_pressed():
	switch_item_special_shop(currItem+1)


func _on_prev_pressed():
	switch_item_special_shop(currItem-1)
	
	


func _on_upgrades_pressed() -> void:
	currShop = 0
	switch_shop(currShop)


func _on_special_shop_pressed() -> void:
	currShop = 1
	switch_shop(currShop)


func _on_magic_pressed() -> void:
	currShop = 2
	switch_shop(currShop)


func _on_upgrade_fuel_pressed():
	game_manager.upgrade_fuel()
	
		
	game_manager.base_miles_per_second += 5
	



func _on_upgrade_cpu_pressed():
	pass # Replace with function body.
	




func _on_upgrade_plating_pressed():
	pass # Replace with function body.



func _on_upgrade_parts_pressed():
	pass # Replace with function body.
