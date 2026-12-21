extends Interaction

const INPUTS := {
	"attack" : 	["1", "Attack"],
	"dodge" : 	["2", "Dodge"],
	"flee" : 	["3", "Flee"]
}

func enter() -> void:
	game.screen.println("Welcome to the combat interaction")

func request_input() -> Dictionary:
	game.screen.println("You are fighting: " + get_child(0).name)
	for key in INPUTS:
		game.screen.println(INPUTS[key][0] + ": " + INPUTS[key][1])
	return INPUTS

func handle_input(input: String) -> void:
	if input == "flee":
		pop_interaction.emit()

func exit() -> void:
	game.screen.println("Made it out alive")
	game.player.can_fight = false
	queue_free()
