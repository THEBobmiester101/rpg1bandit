extends Interaction

const DayInteraction = preload("res://scripts/interactions/day.gd")

enum { NAME, CATCHPHRASE }
static var is_requesting := NAME

const NAMES := {
	"Tom Cross" : ["1", "Tom Cross", "tom", "cross"],
	
	"custom" : ["->", "or enter a custom name"]
}

const CATCHPHRASES := {
	"[wave]...I need a drink[/wave]" : ["1", "[wave]...I need a drink[/wave]", "I need a drink"],
	
	"custom" : ["->", "or enter a custom catchphrase"]
}


# interaction starts
func enter() -> void:
	pass

# the interaction can make a request for player inputs
func request_input() -> Dictionary:
	if not game.player.char_name:
		game.screen.println("Pick your character's name")
		for key in NAMES:
			game.screen.println(NAMES[key][0] + ": " + NAMES[key][1])
		return NAMES
	elif not game.player.catch_phrase:
		game.screen.println("Set your character's catchphrase")
		for key in CATCHPHRASES:
			game.screen.println(CATCHPHRASES[key][0] + ": " + CATCHPHRASES[key][1])
		return CATCHPHRASES
	else:
		switch_interaction.emit(DayInteraction.new())
		return {}
	return {}

# one of the requested inputs is returned
func handle_input(input: String) -> void:
	match is_requesting:
		NAME:
			game.screen.printHLine()
			game.player.char_name = input
			game.screen.println("Character name set to " + input)
			game.screen.printHLine()
			is_requesting = CATCHPHRASE
			return
		CATCHPHRASE:
			game.screen.printHLine()
			game.player.catch_phrase = input
			game.screen.println("Character catchphrase set to " + input)
			game.screen.printHLine()
			switch_interaction.emit(DayInteraction)
			return
	pass

# interaction ends
func exit() -> void:
	is_requesting = NAME
	queue_free()
