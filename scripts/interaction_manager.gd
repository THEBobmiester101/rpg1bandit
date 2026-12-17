extends Node

var _interaction_stack: Array[Node] = []

func _on_push_interaction(type: Variant) -> void:
	var new_interaction = type.create()
	_interaction_stack.append(new_interaction)
	new_interaction.push_interaction.connect(_on_push_interaction)
	new_interaction.pop_interaction.connect(_on_pop_interaction)
	new_interaction.switch_interaction.connect(_on_switch_interaction)
	new_interaction.enter()

func _on_pop_interaction() -> void:
	var old_interaction = _interaction_stack.pop_back()
	old_interaction.push_interaction.disconnect(_on_push_interaction)
	old_interaction.pop_interaction.disconnect(_on_pop_interaction)
	old_interaction.switch_interaction.disconnect(_on_switch_interaction)
	old_interaction.exit()

func _on_switch_interaction(type: Variant) -> void:
	_on_pop_interaction()
	_on_push_interaction(type)




const MainInteraction = preload("res://scripts/main_interaction.gd")
func _ready() -> void:
	Interaction.game = get_parent()
	_on_push_interaction(MainInteraction)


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
