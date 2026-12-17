extends Node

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
