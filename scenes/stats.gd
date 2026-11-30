extends CanvasLayer
@onready var current_damage = $"Control/current damage"
@onready var total_exp = $"Control/total exp"
@onready var cars_destroyed = $"Control/cars destroyed"
@onready var total_miles = $"Control/total miles"
@onready var miles_multiplied = $"Control/Miles multiplied"
@onready var game_manager = %GameManager

var open = false

func _on_open_stats_pressed():
	if not open:
		get_node("Anim").play("move in")
		open = true
	current_damage.text = "Current Damage :  " + str(game_manager.extra_damage + 1)
	total_miles.text = "Total Miles Traveled :  " + str(snapped(game_manager.total_miles, 1))
	miles_multiplied.text = "miles multiplier :  " + str(snapped(game_manager.engine_multiplier * game_manager.level_multiplier, 0.01))
	total_exp.text = "total experience gained :  " + str(snapped(game_manager.exp_total, 1))
	cars_destroyed.text = "total cars destroyed :  " + str(game_manager.cars_destroyed_total)

func _on_close_pressed():
	if open:
		get_node("Anim").play("move out")
		open = false
