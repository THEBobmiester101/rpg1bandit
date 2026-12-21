extends Interaction

const CombatScene = preload("res://scenes/combat.tscn")
const RestInteraction = preload("res://scripts/interactions/rest.gd")
const NewDayInteraction = preload("res://scripts/interactions/new_day.gd")


const INPUTS := {
	"fight" : 	["1", "Find enemy to fight", "fight"],
	"rest" : 	["2", "Rest and recover", "rest"],
	"shop" : 	["3", "Visit shop", "shop"],
	"newday" : 	["4", "Next day", "new day", "newday"],
	"quit" :	["5", "Quit", "quit"]
}


func enter() -> void:
	pass


func request_input() -> Dictionary:
	game.screen.println("What would you like to do?")	
	for key in INPUTS:
		game.screen.println(INPUTS[key][0] + ": " + INPUTS[key][1])
	return INPUTS


func handle_input(input: String) -> void:
	if input == "fight":
		# the combat scene is re-instantiated every time
		var combat = CombatScene.instantiate()
		game.add_child(combat)
		push_interaction.emit(combat)
	
	if input == "rest":
		push_interaction.emit(RestInteraction.new())
	
	if input == "shop":
		# the shop is one and the same throughout the game
		push_interaction.emit(game.shop)
	
	if input == "newday":
		push_interaction.emit(NewDayInteraction.new())
	
	if input == "quit":
		game.get_tree().quit()


func exit() -> void:
	pass
