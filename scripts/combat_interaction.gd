extends Interaction

func enter(game: Node) -> void:
	super(game)
	print("Welcome to the combat interaction")

func request_input() -> Array[int]:
	print("Press 1 to exit combat")
	return [1]

func handle_input(input: int) -> void:
	if input == 1:
		game.pop_interaction()

func exit() -> void:
	pass
