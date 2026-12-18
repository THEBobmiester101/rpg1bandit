class_name MainInteraction extends Interaction

const CombatScene = preload("res://scenes/combat.tscn")


const INPUTS := {
	"fight" : 	["1", "Find enemy to fight"],
	"rest" : 	["2", "Rest and recover"],
	"shop" : 	["3", "Visit shop"],
	"newday" : 	["4", "Next day", "new day", "newday"],
	"quit" :	["5", "Quit"]
}


func enter() -> void:
	pass

func request_input() -> Dictionary:
	print("What would you like to do?")	
	for key in INPUTS:
		print(INPUTS[key][0], ": ", INPUTS[key][1])
	return INPUTS

func handle_input(input: String) -> void:
	if input == "fight":
		# the combat scene is re-instantiated every time
		var combat = CombatScene.instantiate()
		game.add_child(combat)
		push_interaction.emit(combat)
	
	if input == "shop":
		# the shop is one and the same throughout the game
		push_interaction.emit(game.find_child("Shop"))
	
	if input == "quit":
		game.get_tree().quit()

func exit() -> void:
	pass
