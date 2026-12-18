extends Node

const MainInteraction = preload("res://scripts/interactions/main.gd")


var _interaction_stack: Array[Interaction] = []

func _on_push_interaction(interaction: Interaction) -> void:
	_interaction_stack.append(interaction)
	interaction.push_interaction.connect(_on_push_interaction)
	interaction.pop_interaction.connect(_on_pop_interaction)
	interaction.switch_interaction.connect(_on_switch_interaction)
	print("------------------------")
	interaction.enter()

func _on_pop_interaction() -> void:
	var interaction = _interaction_stack.pop_back()
	interaction.push_interaction.disconnect(_on_push_interaction)
	interaction.pop_interaction.disconnect(_on_pop_interaction)
	interaction.switch_interaction.disconnect(_on_switch_interaction)
	interaction.exit()
	print("------------------------")
	
func _on_switch_interaction(interaction: Interaction) -> void:
	_on_pop_interaction()
	_on_push_interaction(interaction)


func _ready() -> void:
	Interaction.game = get_parent()
	_on_push_interaction(MainInteraction.new())

var input_request = null
func _process(delta: float) -> void:
	if input_request == null:
		print()
		input_request = _interaction_stack[-1].request_input()

# map inputs to keys in the input request
func _on_user_input_handler_user_input(input: String) -> void:
	input = input.to_lower()
	for key in input_request:
		if input in input_request[key]:
			_interaction_stack[-1].handle_input(key)
			input_request = null
			return
