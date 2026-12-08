extends Node

const Interaction = preload("res://scripts/interaction.gd")
var _interaction_stack: Array[Interaction] = []

func push_interaction(interaction: Interaction) -> void:
	_interaction_stack.append(interaction)
	interaction.enter(self)

func pop_interaction() -> void:
	_interaction_stack[-1].exit()
	_interaction_stack.pop_back()


const MainInteraction = preload("res://scripts/main_interaction.gd")
func _ready() -> void:
	push_interaction(MainInteraction.new())


var input_request = null
func _process(delta: float) -> void:
	if input_request == null:
		print()
		input_request = _interaction_stack[-1].request_input()


func _unhandled_key_input(event: InputEvent) -> void:
	if not event is InputEventKey:
		return
	if event.pressed:
		var input = 1 if event.keycode == KEY_1 else (
					2 if event.keycode == KEY_2 else (
					3 if event.keycode == KEY_3 else (
					4 if event.keycode == KEY_4 else (
					5 if event.keycode == KEY_5 else (
					6 if event.keycode == KEY_6 else (
					7 if event.keycode == KEY_7 else (
					8 if event.keycode == KEY_8 else (
					9 if event.keycode == KEY_9 else (
					0 if event.keycode == KEY_0 else -1 )))))))))
		if input in input_request:
			_interaction_stack[-1].handle_input(input)
			input_request = null
