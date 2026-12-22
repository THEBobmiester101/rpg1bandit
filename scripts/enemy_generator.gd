extends Interaction

#region: danger variables
var attack_min : int = 1
var attack_max : int = 4
var crit_min : 	 int = 1
var crit_max :	 int = 3
var danger := {
	1 : {	"threshold_value": 	0,
			"threshold_string": 	"not very dangerous",
			"threshold_gold": 0 },
	2 : {	"threshold_value": 	3,
			"threshold_string": 	"mildly dangerous",
			"threshold_gold": 3 },
	3 : {	"threshold_value": 	6,
			"threshold_string": 	"dangerous",
			"threshold_gold": 8 },
	4 : {	"threshold_value": 	9,
			"threshold_string": 	"very dangerous",
			"threshold_gold": 15 },}
var danger_bbc := "red"

#region: toughness variables
var health_min : int = 1
var health_max : int = 10
var health_multiplier : int = 3
var natural_armor_min : int = 0
var natural_armor_max : int = 2
var toughness := {
	1 : {	"threshold_value": 	0,
			"threshold_string": 	"not very tough",
			"threshold_gold": 0 },
	2 : {	"threshold_value": 	10,
			"threshold_string": 	"somewhat tough",
			"threshold_gold": 1 },
	3 : {	"threshold_value": 	20,
			"threshold_string": 	"tough",
			"threshold_gold": 4 },
	4 : {	"threshold_value": 	30,
			"threshold_string": 	"very tough",
			"threshold_gold": 7 },}
var toughness_bbc := "green"

#region: swiftness variables
var dodge_min : int = -2
var dodge_max : int = 3
var swiftness := {
	1 : {	"threshold_value": 	-10,
			"threshold_string": 	"unusually slow",
			"threshold_gold": 0 },
	2 : {	"threshold_value": 	-1,
			"threshold_string": 	"", #this is average speed for a person
			"threshold_gold": 1 },
			
	3 : {	"threshold_value": 	0,
			"threshold_string": 	"agile",
			"threshold_gold": 4 },
			
	4 : {	"threshold_value": 	2,
			"threshold_string": 	"very agile",
			"threshold_gold": 7 },}
var swiftness_bbc := "yellow"

func generate_enemy():
	
	var attack := randi_range(attack_min, attack_max)
	var crit := randi_range(crit_min, crit_max)
	var health := health_multiplier * randi_range(health_min, health_max)
	var natural_armor := randi_range(natural_armor_min, natural_armor_max)
	var dodge := randi_range(dodge_min, dodge_max)
	
	var danger_valuation := (2 * attack) + crit
	var toughness_valuation := health + (4 * natural_armor)
	var swiftness_valuation := dodge
	
	var descriptors_bbc_lib = [danger_bbc, toughness_bbc, swiftness_bbc]
	var descriptors : Array[String] = []
	var descriptors_bbc : Array[String] = []
	var gold_bounty : int = 0
	var valuations : Array[int] = [danger_valuation, toughness_valuation, swiftness_valuation]
	var i := 0
	for category in [danger, toughness, swiftness]:
		var threshold : Dictionary
		var category_keys = category.keys()
		category_keys.sort()
		for key in category_keys:
			if valuations[i] > category[key]["threshold_value"]:
				threshold = category[key]
		if threshold["threshold_string"]:
			descriptors.append(threshold["threshold_string"])
			descriptors_bbc.append(descriptors_bbc_lib[i])
		gold_bounty += threshold["threshold_gold"]
		i += 1
	var description = "Enemy is " + ", ".join(descriptors) + ", and worth " + str(gold_bounty) + " gold"
	
	game.screen.print("Enemy is ")
	for j in range(descriptors.size()):
		game.screen.print(descriptors[j] + ", ", descriptors_bbc[j])
	game.screen.print(", and worth ")
	game.screen.println(str(gold_bounty) + " gold", "gold")
	
	pass
