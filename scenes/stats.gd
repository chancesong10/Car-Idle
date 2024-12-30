extends CanvasLayer
@onready var current_damage = $"Control/current damage"
@onready var total_exp = $"Control/total exp"
@onready var cars_destroyed = $"Control/cars destroyed"
@onready var total_miles = $"Control/total miles"
@onready var miles_multiplied = $"Control/Miles multiplied"
@onready var game_manager = %GameManager 
@onready var shop = $"../shop"

var button_off = true

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass



func _on_open_stats_pressed():
	if button_off: 
		get_node("Anim").play("move in")
		button_off = false
	current_damage.text = "Current Dammage :  " + str(game_manager.current_extra_damage + 1)
	total_miles.text = "Total Miles Traveled :  "  + str(snapped((game_manager.total_miles), 1))
	miles_multiplied.text = "miles multiplier :  " + str(game_manager.engine_multiplier * game_manager.level_multiplier)
	total_exp.text = "total experience gained :  " + str(snapped((game_manager.exp_total), 1))
	cars_destroyed.text = "total cars destroyed :  " + str(game_manager.cars_destroyed_total)
	



func _on_close_pressed():
	button_off = false
	if not button_off:
		get_node("Anim").play("move out")
		button_off = true
