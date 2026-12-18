class_name CombatInteraction extends Interaction

const INPUTS := {
	"attack" : 	["1", "Attack"],
	"dodge" : 	["2", "Dodge"],
	"flee" : 	["3", "Flee"]
}

func enter() -> void:
	print("Welcome to the combat interaction")

func request_input() -> Dictionary:
	print("You are fighting: ", get_child(0).name)
	for key in INPUTS:
		print(INPUTS[key][0], ": ", INPUTS[key][1])
	return INPUTS

func handle_input(input: String) -> void:
	if input == "flee":
		pop_interaction.emit()

func exit() -> void:
	print("Made it out alive")
	queue_free()
