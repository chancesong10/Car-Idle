extends CanvasLayer

# Which tab of the shop is showing.
enum ShopTab { UPGRADES, SPECIAL, MAGIC }

# Items in the special shop, in the order next/prev cycles through them.
enum SpecialItem { ENGINE, BUMPERS, BIGGER_GEARS }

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
@onready var label_price_parts = $"Panel/Control/briefcaseUpgrades/VBoxContainer/optomized parts/description parts"
@onready var upgrade_parts: Button = $"Panel/Control/briefcaseUpgrades/VBoxContainer/optomized parts/upgrade parts"
@onready var label_gear = $"Panel/Control/briefcaseUpgrades/VBoxContainer/gear/description gear"
@onready var label_price_gear = $"Panel/Control/briefcaseUpgrades/VBoxContainer/gear/upgrade gear"

var curr_item: int = SpecialItem.ENGINE
var curr_shop: int = ShopTab.UPGRADES
var open := false

func _ready():
	switch_shop()

# --- tab switching ----------------------------------------------------------

func switch_shop():
	match curr_shop:
		ShopTab.UPGRADES:
			show_upgrades_shop()
		ShopTab.SPECIAL:
			show_special_item(curr_item)
		ShopTab.MAGIC:
			show_magic_shop()

func show_upgrades_shop():
	title.text = "upgrades shop"
	empty_out_button_and_text()
	briefcase_upgrades.visible = true
	update_briefcase_gear_text()
	update_briefcase_parts_text()

func show_magic_shop():
	title.text = "magic shop"
	empty_out_button_and_text()
	briefcase_upgrades.visible = false

func show_special_item(item: int):
	title.text = "special shop"
	briefcase_upgrades.visible = false
	purchase.visible = true
	next.visible = true
	prev.visible = true
	# posmod wraps -1 back to the last item (plain % would give -1 and do nothing).
	curr_item = posmod(item, SpecialItem.size())
	engine.visible = curr_item == SpecialItem.ENGINE
	bumper.visible = curr_item == SpecialItem.BUMPERS
	gear.visible = curr_item == SpecialItem.BIGGER_GEARS
	update_special_item_text()

func empty_out_button_and_text():
	engine.visible = false
	bumper.visible = false
	gear.visible = false
	label_item.text = ""
	label_description.text = ""
	label_price.text = ""
	purchase.visible = false
	next.visible = false
	prev.visible = false

# --- text ---------------------------------------------------------------------

func update_special_item_text():
	match curr_item:
		SpecialItem.ENGINE:
			label_item.text = "V" + str(game_manager.engine_level) + " Engine"
			label_description.text = "x2 Miles/Second"
			set_price(game_manager.engine_cost(), game_manager.engine_maxed())
		SpecialItem.BUMPERS:
			label_item.text = "explosive bumpers"
			label_description.text = "+1 damage"
			set_price(game_manager.damage_cost(), game_manager.damage_maxed())
		SpecialItem.BIGGER_GEARS:
			label_item.text = "bigger gears"
			label_description.text = "increases gear drop rate"
			label_price.text = "coming soon"
			purchase.disabled = true

func set_price(cost: int, maxed: bool):
	if maxed:
		label_price.text = "MAX"
		purchase.disabled = true
	else:
		label_price.text = str(cost) + " M"
		purchase.disabled = false

func update_briefcase_gear_text():
	label_gear.text = "increases speed by " + str(game_manager.gear_basic_production) + "m/h"
	label_price_gear.text = "PURCHASE " + str(game_manager.cost_gear()) + "M"

func update_briefcase_parts_text():
	label_price_parts.text = "Increases Acceleration by\n" + str(game_manager.parts_acceleration_bonus) + "m/h"
	upgrade_parts.text = "PURCHASE " + str(game_manager.cost_parts()) + "M"

# --- signal handlers (connected in shop.tscn / game.tscn) ---------------------

func _on_open_shop_pressed():
	if open:
		get_node("Anim").play("move_away")
		open = false
	else:
		get_node("Anim").play("move")
		open = true
		switch_shop()

func _on_close_pressed():
	if open:
		get_node("Anim").play("move_away")
		open = false

func _on_purchase_pressed():
	var bought := false
	match curr_item:
		SpecialItem.ENGINE:
			bought = game_manager.upgrade_engine()
		SpecialItem.BUMPERS:
			bought = game_manager.upgrade_damage()
	if bought:
		update_special_item_text()
	else:
		print("not enough miles")

func _on_next_pressed():
	show_special_item(curr_item + 1)

func _on_prev_pressed():
	show_special_item(curr_item - 1)

func _on_upgrades_pressed() -> void:
	curr_shop = ShopTab.UPGRADES
	switch_shop()

func _on_special_shop_pressed() -> void:
	curr_shop = ShopTab.SPECIAL
	switch_shop()

func _on_magic_pressed() -> void:
	curr_shop = ShopTab.MAGIC
	switch_shop()

# Connected to the "upgrade gear" button (the handler name is historical).
func _on_upgrade_fuel_pressed():
	# Buy first, then refresh, so the label shows the *next* price.
	game_manager.upgrade_gear()
	update_briefcase_gear_text()

func _on_upgrade_parts_pressed():
	game_manager.upgrade_parts()
	update_briefcase_parts_text()

func _on_upgrade_cpu_pressed():
	pass # not implemented yet

func _on_upgrade_plating_pressed():
	pass # not implemented yet
