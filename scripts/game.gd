class_name Game extends Node2D

@onready var screen : Screen = $Screen
@onready var player : Player = $Player
@onready var shop : Node = $Shop

const DayZeroInteraction = preload("res://scripts/interactions/day_zero.gd")

# Game._ready() will be called last as it sits at the top of the scene tree
# -> once all children are ready start the main interaction
func _ready() -> void:
	$InteractionManager._on_push_interaction(DayZeroInteraction.new())
