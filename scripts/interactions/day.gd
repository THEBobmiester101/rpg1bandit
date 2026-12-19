extends Interaction

const CombatScene = preload("res://scenes/combat.tscn")
const RestInteraction = preload("res://scripts/interactions/rest.gd")
const DayInteraction = preload("res://scripts/interactions/day.gd")


const INPUTS := {
	"fight" : 	["1", "Find enemy to fight", "fight"],
	"rest" : 	["2", "Rest and recover", "rest"],
	"shop" : 	["3", "Visit shop", "shop"],
	"newday" : 	["4", "Next day", "new day", "newday"],
	"quit" :	["5", "Quit", "quit"]
}

static var num_days = 0

var day_events_summary : Array[String] = [""]


func enter() -> void:
	num_days += 1
	
	game.screen.println("Another day, another adventure")
	game.screen.println("Day " + str(num_days) + " begins")

	if num_days > 1:
		#self.player.assess_health()
		pass
	else:
		#print(player_catchphrase)
		pass
	game.screen.printHLine()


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
		switch_interaction.emit(DayInteraction.new())
	
	if input == "quit":
		game.get_tree().quit()


func exit() -> void:
	game.screen.printHLine()
	game.screen.println("Day " + str(num_days) + " ends")
	if len(day_events_summary) > 0:
		game.screen.println("Summary:")
		game.screen.println("- " + "\n- ".join(day_events_summary))
