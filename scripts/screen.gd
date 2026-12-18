class_name Screen extends Control

signal user_input(input)

@onready var text_history : RichTextLabel = $TextHistory
@onready var text_input : LineEdit = $TextInput


func print(text):
	text_history.append_text(text)

func println(text = ""):
	self.print(text + "\n")

func printHLine():
	self.println("----------------------------------")


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed:
		
		# Handle Backspace
		if event.keycode == KEY_BACKSPACE:
			text_input.text = text_input.text.left(-1)
		
		elif not event.echo:
			# Handle Enter / Return
			if event.keycode == KEY_ENTER or event.keycode == KEY_KP_ENTER:
				# step 1: validate user input
				
				# step 2: push text to textbox
				println(text_input.text)
				user_input.emit(text_input.text)
				text_input.text = ""
			
			# Append any printable character (unicode > 0)
			elif event.unicode > 0:
				text_input.text += char(event.unicode)
