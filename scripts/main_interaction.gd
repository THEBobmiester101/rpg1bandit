class_name MainInteraction extends Interaction

static func create():
	return MainInteraction.new()



const CombatInteraction = preload("res://scripts/combat_interaction.gd")
const ShopInteraction = preload("res://scripts/shop_interaction.gd")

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
		1: push_interaction.emit(CombatInteraction)
		3: push_interaction.emit(ShopInteraction)
		5: game.get_tree().quit()


func exit() -> void:
	pass
