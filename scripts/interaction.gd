class_name Interaction extends Node

var game: Node
func enter(game: Node) -> void:
	self.game = game

func request_input() -> Array[int]:
	return []

func handle_input(input: int) -> void:
	pass

func exit() -> void:
	pass
