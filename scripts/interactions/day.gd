extends Interaction

const CombatScene = preload("res://scenes/combat.tscn")
const RestInteraction = preload("res://scripts/interactions/rest.gd")
const DayInteraction = preload("res://scripts/interactions/day.gd")

var event_messages_dict = preload("res://resources/event messages/new_day_messages.tres")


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
	
	game.screen.println(event_messages_dict.get_meta("new_day_messages")[0])
	game.screen.println("Day " + str(num_days) + " begins")

	if num_days > 1:
		#self.player.assess_health()
		pass
	else:
		game.player.say(game.player.catch_phrase)
	game.screen.printHLine()
	
	game.player.can_fight = true
	game.player.can_rest = true


func request_input() -> Dictionary:
	game.screen.println("What would you like to do?")	
	for key in INPUTS:
		game.screen.println(INPUTS[key][0] + ": " + INPUTS[key][1])
	return INPUTS


func handle_input(input: String) -> void:
	if input == "fight":
		if game.player.can_fight:
			# the combat scene is re-instantiated every time
			var combat = CombatScene.instantiate()
			game.add_child(combat)
			push_interaction.emit(combat)
		else:
			game.screen.println("Can't fight any more today")
	
	if input == "rest":
		if game.player.can_rest:
			push_interaction.emit(RestInteraction.new())
		else:
			game.screen.println("Can't rest any more today")
	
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
