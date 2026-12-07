extends Node

@export var stats := Resource


func _ready() -> void:
	stats.health = stats.max_health
	
	
func heal(heal_amount):
	var initial_health = stats.health
	stats.health = clamp(stats.health + heal_amount, 1, stats.max_health)
	var final_health = stats.health
	print("regained ", str(final_health - initial_health), " health")
	pass
