class_name Enemy extends Interaction

#region: BASIC INTERACTION FUNCTIONS

const INPUTS := {
	"attack" : 	["1", "Attack"],
	"dodge" : 	["2", "Dodge"],
	"flee" : 	["3", "Flee"]
}

func enter() -> void:
	game.screen.println("You are fighting: " + name)

func request_input() -> Dictionary:
	game.screen.println("What would you like to do?")
	for key in INPUTS:
		game.screen.println(INPUTS[key][0] + ": " + INPUTS[key][1])
	return INPUTS

func handle_input(input: String) -> void:
	if input == "flee":
		pop_interaction.emit()					# Exit enemy interaction
		get_parent().pop_interaction.emit()		# our own signals got disconnected so exit combat interaction this way

func exit() -> void:
	pass

#endregion


#region: RANDOM ENEMY GENERATION

# danger variables
var attack_min : int = 1
var attack_max : int = 4
var crit_min : 	 int = 1
var crit_max :	 int = 3

# toughness variables
var health_min : int = 1
var health_max : int = 10
var health_multiplier : int = 3
var natural_armor_min : int = 0
var natural_armor_max : int = 2

# swiftness variables
var dodge_min : int = -2
var dodge_max : int = 3

var hybrid_stats : Array[String] = ["danger", "toughness", "swiftness"]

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

# base stats
var attack : int
var crit : int
var health : int
var natural_armor : int
var dodge : int

# hybrid stats
var danger : int:
	get: return 2 * attack + crit
var toughness : int:
	get: return health + 4 * natural_armor
var swiftness : int:
	get: return dodge
var gold : int:
	get: return get_threshold("gold")

# init base stats with random values
func init_rand() -> Node:
	attack		  = randi_range(attack_min, attack_max)
	crit		  = randi_range(crit_min, crit_max)
	health		  = health_multiplier * randi_range(health_min, health_max)
	natural_armor = randi_range(natural_armor_min, natural_armor_max)
	dodge		  = randi_range(dodge_min, dodge_max)
	return self

# query threshold dictionary
func get_threshold(stat_info : String, hybrid_stat_str := "") -> Variant:
	var output
	var h_stat_list : Array[String]
	
	if stat_info == "gold":
		h_stat_list = hybrid_stats
	else:
		h_stat_list = [hybrid_stat_str]
		
	for stat in h_stat_list:
		var highest_id = null	# the "current best" threshold's id; i.e. 1, 2, 3, etc...
		var stat_value = self.get(stat)	# enemy's hybrid stat value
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

#endregion
