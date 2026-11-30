extends Node


#func _ready():
	#var rarity
	#var drop
	#for n in 100:
		##print(get_drops(get_rarity()))
		#rarity = get_rarity()
		#drop = get_drops(rarity)
		#print("rarity: " + str(rarity) + ". drop: " + str(drop))
		

var drops = { "common"    : 15000, #materials
			  "rare"      : 7500,  #more materials
			  "epic"      : 2500,  #gears + materials
			  "legendary" : 50,   #lots of materials + gears
			  "skibidi"   : 5}    #car skin
			
var rng = RandomNumberGenerator.new()

var common_table= {"parts A" : 3000,
				   "parts B" : 2000,
				   "parts C" : 1000,
				   "parts A and B" : 800,
				   "parts A and C" : 600,
				   "parts B and C" : 400,
				   "parts A B and C" :100}
				
var rare_table= {  "x2 parts A" : 3000,
				   "x2 parts B" : 2000,
				   "x2 parts C" : 1000,
				   "x2 parts A and B" : 800,
				   "x2 parts A and C" : 600,
				   "x2 parts B and C" : 400,
				   "x2 parts A B and C" :100}
				
var epic_table = { "x4 parts A" : 2000,
				   "x4 parts B" : 1750,
				   "x4 parts C" :  1500,
				   "3 gears and x4 A": 1000,
				   "5 gears and x4 A and B" : 500,
				   "7 gears and x4 A and B and C" : 100,
}

var legendary_table = { "20 gears" : 2000,
				  "25 gears + x8 A" : 1000,
				  "30 gears + x8 A and B" : 750,
				  "35 gears + x8 A and B and C" : 500,
				  "100 gears" : 100}
				
var skibidi = "CARRRRR"


func _ready():
	rng.randomize()

func get_rarity():
	var sum = 0
	for n in drops:
		sum += drops[n]

	# Pick a number in [0, sum) and walk the weights. Using sum - 1 and `<` gives
	# every rarity exactly its weight (the old inclusive range was off by one).
	var item = rng.randi_range(0, sum - 1)
	for n in drops:
		if item < drops[n]:
			return n
		item -= drops[n]

#func get_drops(n):
	#rng.randomize()
	#
	#var sum = 0
	#
	#if n == "common":
		#for o in common_table:
			#sum += common_table[o]
		#var item = rng.randi_range(0, sum)
		#for o in common_table:
			#if item <= common_table[o]:
				#return o
			#item -= common_table[o]
	#elif n == "rare":
		#for o in rare_table:
			#sum += rare_table[o]
		#var item = rng.randi_range(0, sum)
		#for o in rare_table:
			#if item <= rare_table[o]:
				#return o
			#item -= rare_table[o]
	#elif n == "epic":
		#for o in epic_table:
			#sum += epic_table[o]
		#var item = rng.randi_range(0, sum)
		#for o in epic_table:
			#if item <= epic_table[o]:
				#return o
			#item -= epic_table[o]
	#elif n == "legendary":
		#for o in legendary_table:
			#sum += legendary_table[o]
		#var item = rng.randi_range(0, sum)
		#for o in legendary_table:
			#if item <= legendary_table[o]:
				#return o
			#item -= legendary_table[o]
	#elif n == "skibidi":
		#return skibidi
	#else:
		#print("failed")
		
signal inventory_changed

var inventory = {"metal" : 0,
				 "wood" : 0,
				 "glass" : 0}

func add_to_inventory(material):
	if inventory.has(material):
		inventory[material] += 1
	else:
		inventory[material] = 1
	inventory_changed.emit()
