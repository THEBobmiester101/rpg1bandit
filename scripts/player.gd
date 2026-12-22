class_name Player extends Node

@export var stats := Resource

var char_name : String = "TOM CROSS"
var catch_phrase : String = "[wave]...I need a drink[/wave]"
var can_fight : bool = true
var can_rest : bool = true


func _ready() -> void:
	stats.health = stats.max_health


func say(text: String):
	get_parent().screen.println(char_name + ": " + text)


func heal(heal_amount):
	var initial_health = stats.health
	stats.health = clamp(stats.health + heal_amount, 1, stats.max_health)
	var final_health = stats.health
	print("regained ", str(final_health - initial_health), " health")
	pass
