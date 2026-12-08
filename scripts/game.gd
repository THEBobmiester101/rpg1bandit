extends Node

signal game_state_changed_from
signal game_state_changed_to

@onready var player: Node = $Player
@onready var user_input_handler: Node = $UserInputHandler
@onready var menu: Node = $Menus


@export var event_messages_resource := Resource

var event_messages_dict

var LINE_BREAK := "----------------------------------"
var num_days := 0
var num_wins := 0
var num_gold_total := 0
var fight_permission := true
var rest_permission := true

enum GameState { MAIN, FIGHT, SHOP, REST, NEWDAY }
enum UserInputState { AWAITING, PROCESSING}
var game_state := GameState.MAIN:
	set(input):		# handles setting a new game_state
		print("debug set(game_state): attempting to change game_state index from <", str(game_state), "> to <", str(input), ">")
		var key_found : String = GameState.find_key(input)
		if key_found:
			print("debug set(game_state): valid key found")
			game_state_changed_from.emit(GameState.find_key(game_state))
			game_state = GameState[key_found]
			game_state_changed_to.emit(key_found)
			print("debug set(game_state): game_state set to <" + str(key_found) + "> which is GameState index <" + str(GameState[key_found]) + ">")
		else:
			print("debug set(game_state): invalid key")
			print("debug set(game_state): attempted to set invalid game_state <" + str(input) + ">")
var user_input_state := UserInputState.AWAITING

var user_input := ""			# user's input BEFORE validation
var user_input_validated := ""	# user's input AFTER validation

# these vars were originally imported from other scripts and have not all been implemented
var player_name := "<TOM CROSS>"
var day_events_summary := [""]
var player_catchphrase := "...I need a drink"


func _init() -> void:
	# make local copy of player's stats for profile saving/loading later in development
	#player_stats = load(player_stats)
	#player_stats = player_stats.duplicate()
	event_messages_dict = preload("res://resources/event messages/new_day_messages.tres")
	
	
func update_states(menu_name := "", is_quit := false) -> void:
	user_input_state = UserInputState.PROCESSING
	if is_quit:
		set("game_state", GameState.MAIN)
		pass
	elif user_input_validated:
		match game_state:
			GameState.MAIN:
				#print("state main")
				set("game_state", GameState[user_input_validated.to_upper()])
				pass
			
			GameState.FIGHT:
				#print("state fight")
				pass
				
			GameState.SHOP:
				#print("state shop")
				pass
				
			GameState.REST:
				#print("state rest")
				pass
				
			GameState.NEWDAY:
				#print("state new_day")
				end_day()
				new_day()
				pass
		
	user_input_validated = ""
	user_input_state = UserInputState.AWAITING

func _process(delta: float) -> void:
	match user_input_state:
		UserInputState.AWAITING:
			return
		UserInputState.PROCESSING:
			pass
	#match game_state:
		#GameState.MAIN:
			#print("state main")
			#await_input()
			#pass
			#
		#GameState.FIGHT:
			#print("state fight")
			#await_input()
			#pass
			#
		#GameState.NEWDAY:
			#print("state new_day")
			#end_day()
			#new_day()
			#pass
			#print("Choose a name for your character: ")
			#print("What would you like to do?")
			##match GameBase.get_input_option(GAME_OPTIONS):
				##case 1:
			#if fight_permission == true:
				#rest_permission = false
				##fight = Fight(3)
				##while fight.loop(): 
				##	pass
				##del fight
			#else:
				#print("You're taking it easy today, remember?")
#
				##case 2:
			#if rest_permission == true:
				#player.heal(player.max_health / 2)
				#fight_permission = false
				#rest_permission = false
				#day_events_summary.append("Rested for most of the day")
				#print("Took most of the day to rest and recover")
			#elif fight_permission == true:
				#print("You can't rest on a day you got in a fight!")
			#else:
				#print("You're already taking the day to rest!")
#
				##case 3:
			#print("\nWelcome to the shop.")
			##while shop.loop(player):
				##print()
			##print("See you 'round\n")
#
				##case 4:
			#end_day()
			#new_day()
#
				##case 5:
			##return False
			##
			##print()
			##return True


func game_loop() -> void:
	pass

func new_day() -> void:
	num_days += 1

	print(LINE_BREAK)
	print(event_messages_dict.get_meta("new_day_messages")[0])
	print("Day " + str(num_days) + " begins")
	if num_days > 1:
		#self.player.assess_health()
		pass
	else:
		print(player_catchphrase)
	print(LINE_BREAK)


func end_day() -> void:
	#self.player.end_day()
	fight_permission = true
	rest_permission = true

	print(LINE_BREAK)
	print("Day " + str(num_days) + " ends")
	if len(day_events_summary) > 0:
		print("Summary:")
		print("- " + "\n- ".join(day_events_summary))

	day_events_summary.clear()
	
	
func on_death():
	end_day()
	print(player_name + "\'s journey ends.")
	print("Reached day ", str(num_days), ", killed ", str(num_wins), ", earned ", str(num_gold_total), " gold")


func _on_user_input_handler_user_input(input: String) -> void:
	input = input.to_lower()
	# validate user input against menu options
		# scrubs strings using .to_lower()
	for child in menu.get_children():
		for option_entry in child.INPUTS:
			for suboption in child.INPUTS[option_entry].map(func(s): return s.to_lower()):
				if input in suboption:
					user_input_validated = option_entry.to_lower()
					user_input = input
					var is_quit = false
					if child.name == "Global" && option_entry == "exit":
						is_quit = true
						update_states(child.name, is_quit)
					else:
						update_states(child.name, is_quit)
					return
	
