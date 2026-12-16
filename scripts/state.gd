extends Node

class_name State

# Reference to the state machine
var state_machine : StateMachine

	# virtual methods that class states can override
func _ready() -> void:
	pass
	
	
func _exit_tree() -> void:
	pass
	

func _process(delta: float) -> void:
	pass
	
	
func _physics_process(delta: float) -> void:
	pass
	
	
func _input(event: InputEvent) -> void:
	pass
