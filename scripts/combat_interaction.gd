class_name CombatInteraction extends Interaction

func enter() -> void:
	print("Welcome to the combat interaction")

func request_input() -> Array[int]:
	print("You are fighting: ", get_child(0).name)
	print("Better leave before things get nasty")
	print("Press 1 to exit combat")
	return [1]

func handle_input(input: int) -> void:
	if input == 1:
		pop_interaction.emit()

func exit() -> void:
	print("Made it out alive")
	queue_free()
