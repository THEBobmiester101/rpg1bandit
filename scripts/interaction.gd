class_name Interaction extends Node

static var game: Node

signal push_interaction(type)
signal pop_interaction()
signal switch_interaction(type)

static func create():
	return Interaction.new()

func enter() -> void:
	pass

func request_input() -> Array[int]:
	return []

func handle_input(input: int) -> void:
	pass

func exit() -> void:
	pass
