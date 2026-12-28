class_name Interaction extends Node

# all interactions will be able to conveniently reference the game
static var game : Game

# signals to change interactions
signal push_interaction(type)
signal pop_interaction()
signal switch_interaction(type)


#region virtual functions that all derived Interactions should implement individually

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

#endregion
