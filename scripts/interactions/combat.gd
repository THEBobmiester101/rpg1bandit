extends Interaction

#-------------------------------
#region: BASIC INTERACTION FUNCTIONS
#-------------------------------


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
		var enemy = EnemyScene.instantiate().init_rand()
		enemy.name = "Enemy " + str(get_child_count() + 1)
		add_child(enemy)
	print_enemy_list()

func request_input() -> Dictionary:
	game.screen.println("Which enemy would you like to fight?")
	var inputs = {}
	for i in range(1, get_child_count() + 1):
		inputs[str(i)] = str(i)
	return inputs

func handle_input(input: String) -> void:
	push_interaction.emit(get_child(int(input) - 1))

func exit() -> void:
	game.screen.println("Made it out alive")
	game.player.can_rest = false
	queue_free()

func print_enemy_list():
	for i in range(get_child_count()):
		var enemy = get_child(i) as Enemy
		game.screen.print(enemy.name + " is ")
		for stat in enemy.hybrid_stats:
			game.screen.print(enemy.get_threshold("str", stat) + ", ", bbc_dict[stat])
		game.screen.print("and worth ")
		game.screen.println(str(enemy.gold) + " gold", "color=gold")
