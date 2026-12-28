extends Interaction

const INPUTS := {
	"meal" : 	["1", "Get a meal", "meal"],
	"drink" : 	["2", "Get a drink", "drink"]
}

# interaction starts
func enter() -> void:
	pass

# the interaction can make a request for player inputs
func request_input() -> Dictionary:
	for key in INPUTS:
		game.screen.println(INPUTS[key][0] + ": " + INPUTS[key][1])
	return INPUTS

# one of the requested inputs is returned
func handle_input(input: String) -> void:
	pop_interaction.emit()

# interaction ends
func exit() -> void:
	game.player.can_fight = false
	game.player.can_rest = false
