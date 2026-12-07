extends Node

var combat_scene = preload("res://scenes/combat.tscn")
var shop_scene = preload("res://scenes/shop.tscn")
var await_input: bool = false

var GAME_OPTIONS = [
	"Find enemy to fight", # 1
	"Rest and recover",    # 2
	"Visit shop",          # 3
	"Next day",            # 4
	"Quit"                 # 5
]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	receive_control(null)


# to be called by subscenes to return control to main scene
func receive_control(caller: Node) -> void:
	set_process(true)
	if caller != null:
		caller.queue_free()
	
	print("What would you like to do?")
	for i in range(len(GAME_OPTIONS)):
		print(i+1, ": ", GAME_OPTIONS[i])


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_key_pressed(KEY_1):
		var instance = combat_scene.instantiate()
		add_child(instance)
		set_process(false)
	if Input.is_key_pressed(KEY_3):
		var instance = shop_scene.instantiate()
		add_child(instance)
		set_process(false)
	if Input.is_key_pressed(KEY_5):
		get_tree().quit()
