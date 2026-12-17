class_name ShopInteraction extends Interaction

# Automatically attach shop interaction to shop upon creation
static func create():
	var shop: Node = game.find_child("Shop")
	shop.set_script(ShopInteraction)
	return shop


# > to the eyes of this script "self" is the "Shop" node

func enter() -> void:
	print("Welcome to the shop")

func request_input() -> Array[int]:
	print("What would you like to buy?")
	
	# list items in the shop
	var indices = Array(range(1, get_child_count() + 1), TYPE_INT, "", null)
	for i in indices:
		print(i, ": ", get_child(i - 1).name)
	
	# add exit option to the end
	indices.append(indices[-1] + 1)
	print(indices[-1], ": nothin' else")
	
	return indices

func handle_input(input: int) -> void:
	if input == get_child_count() + 1:
		pop_interaction.emit()

func exit() -> void:
	print("Thanks for visiting our shop today")
	self.set_script(null)
