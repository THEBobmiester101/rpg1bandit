class_name MainInteraction extends Interaction

const CombatScene = preload("res://scenes/combat.tscn")

func enter() -> void:
	pass

func request_input() -> Array[int]:
	print("What would you like to do?")
	const options = {
		1: "Find enemy to fight",
		2: "Rest and recover",
		3: "Visit shop",
		4: "Next day",
		5: "Quit"
	}
	for i in options:
		print(i, ": ", options[i])
	return Array(options.keys(), TYPE_INT, "", null)


func handle_input(input: int) -> void:
	match input:
		# the combat scene is re-instantiated every time
		1: 
			var combat = CombatScene.instantiate()
			game.add_child(combat)
			push_interaction.emit(combat)
		# the shop is one and the same throughout the game
		3: push_interaction.emit(game.find_child("Shop"))
		5: game.get_tree().quit()


func exit() -> void:
	pass
