extends "res://scripts/Spawner.gd"
@onready var game_manager = %GameManager
@onready var random_timer: Timer = $RandomTimer

@export var spawn_radius = 180.0
@export var lane_size = 72.0

const NUM_LANES = 7

var lanes = []

const carScenes = {
	"blue": preload("res://scenes/enemies/blue_enemy.tscn"),
	"white": preload("res://scenes/enemies/enemy.tscn"),
	"missile_truck": preload("res://scenes/enemies/mini_boss_enemy.tscn"),
	"truck": preload("res://scenes/enemies/truck_enemy.tscn")
}

func _ready():
	super._ready()
	# RandomTimer starts itself (autostart) with a random wait time.
	lanes.resize(NUM_LANES)
	lanes.fill(false)

func selectNextSpawnling():
	var random_float = randf()
	if random_float < 0.7:
		next_enemy = carScenes["missile_truck"]
	elif random_float < 0.9:
		next_enemy = carScenes["truck"]
	else:
		next_enemy = carScenes["blue"]

func selectSpawnLane() -> Dictionary:
	var available_lanes = []
	for i in range(lanes.size()):
		if not lanes[i]:
			available_lanes.append(i)

	if available_lanes.is_empty():
		return {"chosen_lane": -1, "x_offset": 0.0}

	var random_lane_index = randi() % available_lanes.size()
	var chosen_lane = available_lanes[random_lane_index]

	lanes[chosen_lane] = true

	# Calculate x_offset (optimized for odd number of lanes):
	var num_lanes = lanes.size()
	var middle_lane_index = (num_lanes - 1) / 2
	var x_offset = float(chosen_lane - middle_lane_index) * lane_size

	return {"x_offset": x_offset, "chosen_lane": chosen_lane}

func spawn():
	selectNextSpawnling()
	var lane_data = selectSpawnLane()
	if lane_data.chosen_lane == -1:
		return # every lane is occupied; try again next tick
	var spawnling = super.spawn()
	spawnling.global_position.x += lane_data.x_offset
	spawnling.game_manager = game_manager
	spawnling.lane_index = lane_data.chosen_lane
	spawnling.car_exited_lane.connect(_on_car_exited_lane.bind(lane_data.chosen_lane))
	return spawnling

func _on_car_exited_lane(lane_index: int):
	# Free up the lane when the car exits
	lanes[lane_index] = false
