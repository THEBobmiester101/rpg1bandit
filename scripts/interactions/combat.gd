extends Interaction

#-------------------------------
#region: BASIC INTERACTION FUNCTIONS
#-------------------------------

const INPUTS := {
	"attack" : 	["1", "Attack"],
	"dodge" : 	["2", "Dodge"],
	"flee" : 	["3", "Flee"]
}

const EnemyScene = preload("res://scenes/enemy.tscn")
var default_enemy_options_count := 3	#player is shown a description of this many enemies and chooses which one to fight
var bbc_dict := {
	"danger" : "color=red",
	"toughness" : "color=green",
	"swiftness" : "color=yellow"
}

func enter() -> void:
	game.screen.println("Welcome to the combat interaction")
	for i in range(default_enemy_options_count):
		add_child(EnemyScene.instantiate().init_rand())
	print_enemy_list()

func request_input() -> Dictionary:
	game.screen.println("Which enemy would you like to fight?")
	#game.screen.print("You are fighting: ")
	#game.screen.println(get_child(0).name, "color=red")
	for key in INPUTS:
		game.screen.println(INPUTS[key][0] + ": " + INPUTS[key][1])
	return INPUTS

func handle_input(input: String) -> void:
	if input == "flee":
		pop_interaction.emit()

func exit() -> void:
	game.screen.println("Made it out alive")
	game.player.can_rest = false
	queue_free()

func print_enemy_list():
	for i in range(get_child_count()):
		var enemy = get_child(i) as Enemy
		game.screen.print("Enemy " + str(i + 1) + " is ")
		for stat in enemy.hybrid_stats:
			game.screen.print(enemy.get_threshold("str", stat) + ", ", bbc_dict[stat])
		game.screen.print("and worth ")
		game.screen.println(str(enemy.gold) + " gold", "color=gold")
