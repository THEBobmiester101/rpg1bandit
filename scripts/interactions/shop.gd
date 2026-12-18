extends Interaction

func enter() -> void:
	game.screen.println("Welcome to the shop")

func request_input() -> Dictionary:
	game.screen.println("What would you like to buy?")
	
	# list items in the shop
	var dict = {}
	var i = 1
	for child in get_children():
		dict[child.name] = [str(i), child.name]
		game.screen.println(str(i) + ": " + child.name)
		i += 1
	
	dict["quit"] = [str(i), "nothin' else"]
	game.screen.println(dict["quit"][0] + ": " + dict["quit"][1])
	return dict

func handle_input(input: String) -> void:
	if input == "quit":
		pop_interaction.emit()

func exit() -> void:
	game.screen.println("Thanks for visiting our shop today")
