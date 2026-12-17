extends State

class_name StateMachine

@export var initial_state : State
var current_state : State
var states : Dictionary = {}

var permissions := {
	"can_fight"	: true,
	"can_rest"	: true
}

@onready var user_input_handler: Node = $"../UserInputHandler"


func _ready() -> void:
	
	# Register all child states
	for child in get_children():
		if child is State:
			states[child.name.to_lower()] = child
			child.state_machine = self
	
	# Start with initial state
	if initial_state:
		change_state(initial_state.name.to_lower())
	pass
	

func _process(delta: float) -> void:
	if current_state:
		current_state.update(delta)
	
	
func _physics_process(delta: float) -> void:
	if current_state:
		current_state.physics_update(delta)
	
	
#func _input(event: InputEvent) -> void:
	#if current_state:
		#current_state.handle_input(event)


func change_state(new_state_name: String) -> void:
	if current_state:
		current_state.exit()
		
	current_state = states.get(new_state_name.to_lower())
	print("Changed to state <" + new_state_name.to_lower() + ">")

	if current_state:
		current_state.enter()
	pass
	
	
func _on_user_input_handler_user_input(input : String) -> void:
	if current_state:
		current_state.handle_input(input)
