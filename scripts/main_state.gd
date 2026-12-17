extends State

class_name MainState


func enter():
	print("Entering main state")
	
func handle_input(input_str : String):
	
	if input_str in self.states.keys():
		state_machine.change_state(input_str)
	
	pass
