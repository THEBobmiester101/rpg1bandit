extends State

class_name MainState


func enter():
	print("Entering main state")
	
func handle_input(event: InputEvent = null, manual_event: = ""):
	
	if manual_event in self.states.keys():
		state_machine.change_state(manual_event)
	
	pass
