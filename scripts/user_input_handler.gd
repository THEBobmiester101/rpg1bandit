extends Node

signal user_input

@onready var text_history: RichTextLabel = $"../Control/TextHistory"
@onready var screen_text: Node = $"../UpdateScreenText"

var typed_text: String = ""

func _unhandled_input(event: InputEvent) -> void:
	
	if event is InputEventKey and event.pressed:
		
		# Handle Backspace
		if event.keycode == KEY_BACKSPACE:
			typed_text = typed_text.left(-1)
			
		elif not event.echo:
			# Handle Enter / Return
			if event.keycode == KEY_ENTER or event.keycode == KEY_KP_ENTER:
				# step 1: validate user input
				
				# step 2: push text to textbox
				user_input.emit(typed_text)
				text_history.append_text(("\n" + typed_text))
				typed_text = ""
				
			# Append any printable character (unicode > 0)
			elif event.unicode > 0:
				typed_text += char(event.unicode)
		
		# Show user input on screen
		screen_text.update_text_input(typed_text)
