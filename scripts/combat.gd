extends Node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("Welcome to the combat scene")
	print("Press space to return to main scene")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_key_pressed(KEY_SPACE):
		print("returning to main scene")
		get_parent().receive_control(self)
