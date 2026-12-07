# Script Function: Updates the text on screen
extends Node

@onready var text_history: RichTextLabel = $"../Control/TextHistory"
@onready var input_text: LineEdit = $"../Control/UserInputText"

@export_group("General")
@export var text_update_delay := 0.05

var delta_total := 0.0
var typed_text: String = ""
var new_console_text : Array = []

func _process(delta: float) -> void:
	# screen text updates are staggered to increase performance
	if delta_total >= text_update_delay:
		delta_total = 0.0
	delta_total += delta
	if delta_total >= text_update_delay:
		input_text.text = typed_text
		for line in new_console_text:
			text_history.append_text("\n> " + line)
		new_console_text.clear()
	pass
	
func update_text_history(input: String) -> void:
	new_console_text.append(input)

func update_text_input(input: String) -> void:
	typed_text = input
