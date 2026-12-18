class_name ShopInteraction extends Interaction

func enter() -> void:
	print("Welcome to the shop")

func request_input() -> Dictionary:
	print("What would you like to buy?")
	
	# list items in the shop
	var dict = {}
	var i = 1
	for child in get_children():
		dict[child.name] = [str(i), child.name]	
		print(i, ": ", child.name)
		i += 1
	
	dict["quit"] = [str(i), "nothin' else"]
	print(dict["quit"][0], ": ", dict["quit"][1])
	return dict

func handle_input(input: String) -> void:
	if input == "quit":
		pop_interaction.emit()

func exit() -> void:
	print("Thanks for visiting our shop today")
