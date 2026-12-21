extends Interaction


# interaction starts
func enter() -> void:
	pass

# the interaction can make a request for player inputs
func request_input() -> Dictionary:
	return {}

# one of the requested inputs is returned
func handle_input(input: String) -> void:
	pass

# interaction ends
func exit() -> void:
	pass
