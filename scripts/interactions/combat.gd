extends Interaction

#-------------------------------
#region: BASIC INTERACTION FUNCTIONS
#-------------------------------

const INPUTS := {
	"attack" : 	["1", "Attack"],
	"dodge" : 	["2", "Dodge"],
	"flee" : 	["3", "Flee"]
}

@export var enemy_generator : Node
var enemies := {}
var default_enemy_options_count := 3	#player is shown a description of this many enemies and chooses which one to fight
var children : Array[Node]

func enter() -> void:
	game.screen.println("Welcome to the combat interaction")
	children = []
	for child in get_children():
		children.append(child)
	generate_enemy_count(default_enemy_options_count)
	print_enemy_list()
	

func request_input() -> Dictionary:
	game.screen.print("Which enemy would you like to fight?")
	#game.screen.print("You are fighting: ")
	#game.screen.println(get_child(0).name, "color=red")
	for key in INPUTS:
		game.screen.println(INPUTS[key][0] + ": " + INPUTS[key][1])
	return INPUTS

func handle_input(input: String) -> void:
	if input == "flee":
		pop_interaction.emit()

func exit() -> void:
	game.screen.println("Made it out alive")
	game.player.can_rest = false
	enemies.clear()
	queue_free()


#-------------------------------
#region: RANDOM ENEMY GENERATION
#-------------------------------

#region: danger variables
var attack_min : int = 1
var attack_max : int = 4
var crit_min : 	 int = 1
var crit_max :	 int = 3

#region: toughness variables
var health_min : int = 1
var health_max : int = 10
var health_multiplier : int = 3
var natural_armor_min : int = 0
var natural_armor_max : int = 2

#region: swiftness variables
var dodge_min : int = -2
var dodge_max : int = 3

var hybrid_stats : Array[String] = ["danger", "toughness", "swiftness"]

var bbc_dict := {
	"danger" : "color=red",
	"toughness" : "color=green",
	"swiftness" : "color=yellow"
}

var thresholds_dict  : Dictionary = {
	"danger" : {		#thresholds must be listed lowest to highest for generate_enemy() function
		1 : {	"value": 	0,
				"str": 	"not very dangerous",
				"gold": 0 },
		2 : {	"value": 	3,
				"str": 	"mildly dangerous",
				"gold": 3 },
		3 : {	"value": 	6,
				"str": 	"dangerous",
				"gold": 8 },
		4 : {	"value": 	9,
				"str": 	"very dangerous",
				"gold": 15 },},
	"toughness" : {
		1 : {	"value": 	0,
				"str": 	"not very tough",
				"gold": 0 },
		2 : {	"value": 	10,
				"str": 	"somewhat tough",
				"gold": 1 },
		3 : {	"value": 	20,
				"str": 	"tough",
				"gold": 4 },
		4 : {	"value": 	30,
				"str": 	"very tough",
				"gold": 7 },},
	"swiftness" : {
		1 : {	"value": 	-10,
				"str": 	"unusually slow",
				"gold": 0 },
		2 : {	"value": 	-1,
				"str": 	"", #this is average speed for a person
				"gold": 1 },
				
		3 : {	"value": 	0,
				"str": 	"agile",
				"gold": 4 },
				
		4 : {	"value": 	2,
				"str": 	"very agile",
				"gold": 7 },}
	}

func generate_enemy(id = enemies.size()) -> Dictionary:
	var enemy_stats = {
		"id" : 	id,
		"attack" : 		randi_range(attack_min, attack_max),
		"crit" : 		randi_range(crit_min, crit_max),
		"health" : 		health_multiplier * randi_range(health_min, health_max),
		"natural_armor" : 	randi_range(natural_armor_min, natural_armor_max),
		"dodge" : 		randi_range(dodge_min, dodge_max),
		
		"danger" : 0,
		"toughness" : 0,
		"swiftness" : 0,
		
		"gold" : 0
	}
	
	enemy_stats["danger"] = (2 * enemy_stats["attack"]) + enemy_stats["crit"]
	enemy_stats["toughness"] = enemy_stats["health"] + (4 * enemy_stats["natural_armor"])
	enemy_stats["swiftness"] = enemy_stats["dodge"]
	
	enemy_stats["gold"] = get_threshold(enemy_stats, "gold")
	
	enemies[enemy_stats["id"]] = enemy_stats # Function should end here
	
	return enemy_stats


# this could be a for loop but I'm making it recursive for fun
# 	infinite recursions counter: 0
func generate_enemy_count(count := 3, clear_current_enemy_list := true, current_list := []) -> Array:
	if clear_current_enemy_list:
		enemies.clear()
	if current_list.size() >= count:
		return current_list
	else:
		current_list.append(generate_enemy(current_list.size()))
		return generate_enemy_count(count, false, current_list)
		

func print_enemy_list():
	#danger level evaluations
	for e in enemies.keys():
		
		game.screen.print("Enemy " + str(e) + " is ")
		
		for stat in hybrid_stats:	#	"danger", "toughness", "swiftness"
			game.screen.print(get_threshold(enemies[e], "str", stat) + ", ", bbc_dict[stat])
			#game.screen.print(thresholds_dict[stat][highest_threshold]["str"] + ", ", bbc_dict[stat])
		game.screen.print("and worth ")
		game.screen.println(str(enemies[e]["gold"]) + " gold", "color=gold")
	
	pass
	

func get_threshold(enemy : Dictionary, stat_info : String, hybrid_stat_str := "") -> Variant:
	var output
	var h_stat_list : Array[String]
	
	if stat_info == "gold":
		h_stat_list = hybrid_stats
	else:
		h_stat_list = [hybrid_stat_str]
		
	for stat in h_stat_list:
		var highest_id = null	# the "current best" threshold's id; i.e. 1, 2, 3, etc...
		var stat_value = enemy[stat]	# enemy's hybrid stat value
		var stat_thresholds : Dictionary = thresholds_dict[stat]	# the set of thresholds for a given hybrid stat
		highest_id = null
		for threshold_id in stat_thresholds:	# looks at each threshold level for the stat
			var dict_threshold_value = stat_thresholds[threshold_id]["value"]	# dictionary value to compare stat_value to
			
			if stat_value > dict_threshold_value:
				if highest_id == null:	# starting highest_id = dict's lowest threshold id (dict should be ordered low to high)
					highest_id = threshold_id
				elif highest_id != null && dict_threshold_value > highest_id:	# switch the current best id to a better (higher) one
					highest_id = threshold_id
				else:
					pass
		if output == null:
			output = stat_thresholds[highest_id][stat_info]
		else:
			output += stat_thresholds[highest_id][stat_info]
			
	return output
