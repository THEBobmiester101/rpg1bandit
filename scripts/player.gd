class_name Player extends Node

@export var stats := Resource

var char_name : String = ""
var catch_phrase : String = ""
var can_fight : bool = true
var can_rest : bool = true

#region: Combat stats
@export var max_health := 10
var health : int
@export var attack := 1
@export var crit_chance := 1
@export var crit_damage := 1
@export var speed := 1
##region

func _ready() -> void:
	health = max_health


func say(text: String):
	get_parent().screen.println(char_name + ": " + text)


func heal(heal_amount):
	var initial_health = stats.health
	stats.health = clamp(stats.health + heal_amount, 1, stats.max_health)
	var final_health = stats.health
	print("regained ", str(final_health - initial_health), " health")
	pass
