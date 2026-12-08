extends Interaction

var shop: Node

func enter(game: Node) -> void:
	super(game)
	shop = game.find_child("Shop")
	print("Welcome to the shop")

func request_input() -> Array[int]:
	print("What would you like to buy?")
	
	# list items in the shop
	var indices = Array(range(1, shop.get_child_count() + 1), TYPE_INT, "", null)
	for i in indices:
		print(i, ": ", shop.get_child(i - 1).name)
	
	# add exit option to the end
	indices.append(indices[-1] + 1)
	print(indices[-1], ": nothin' else")
	
	return indices

func handle_input(input: int) -> void:
	if input == shop.get_child_count() + 1:
		game.pop_interaction()

func exit() -> void:
	print("Thanks for visiting our shop today")
