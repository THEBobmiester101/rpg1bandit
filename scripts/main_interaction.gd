extends Interaction

const CombatInteraction = preload("res://scripts/combat_interaction.gd")
const ShopInteraction = preload("res://scripts/shop_interaction.gd")


func enter(game: Node) -> void:
	super(game)
	print("Welcome to RPG Bandit")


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
		1: game.push_interaction(CombatInteraction.new())
		3: game.push_interaction(ShopInteraction.new())
		5: game.get_tree().quit()


func exit() -> void:
	pass
