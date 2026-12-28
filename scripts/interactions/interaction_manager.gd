extends Node

@onready var game : Game = get_parent()


var _interaction_stack: Array[Interaction] = []

func _on_push_interaction(interaction: Interaction) -> void:
	_interaction_stack.append(interaction)
	interaction.push_interaction.connect(_on_push_interaction)
	interaction.pop_interaction.connect(_on_pop_interaction)
	interaction.switch_interaction.connect(_on_switch_interaction)
	game.screen.printHLine()
	interaction.enter()

func _on_pop_interaction() -> void:
	var interaction = _interaction_stack.pop_back()
	interaction.push_interaction.disconnect(_on_push_interaction)
	interaction.pop_interaction.disconnect(_on_pop_interaction)
	interaction.switch_interaction.disconnect(_on_switch_interaction)
	interaction.exit()
	game.screen.printHLine()
	
func _on_switch_interaction(interaction: Interaction) -> void:
	_on_pop_interaction()
	_on_push_interaction(interaction)


func _ready() -> void:
	Interaction.game = game

var input_request = null
func _physics_process(delta: float) -> void:
	if input_request == null:
		game.screen.println()
		input_request = _interaction_stack[-1].request_input()
		if not input_request:
			input_request = null

# map inputs to keys in the input request
func _on_screen_user_input(input: String) -> void:
	var input_lower = input.to_lower()
	for key in input_request:
		for string in input_request[key]:
			if input_lower == string.to_lower():
				_interaction_stack[-1].handle_input(key)
				input_request = null
				return
		if key == "custom":
			_interaction_stack[-1].handle_input(input)	# custom inputs retain their casing (uppercase/lowercase/mixed)
			input_request = null
			return
