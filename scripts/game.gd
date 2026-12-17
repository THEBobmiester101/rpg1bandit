extends Node

signal game_state_changed_from
signal game_state_changed_to

@onready var player: Node = $Player
@onready var user_input_handler: Node = $UserInputHandler
@onready var menu: Node = $Menus
@onready var state_machine: StateMachine = $StateMachine

@export var event_messages_resource := Resource

var event_messages_dict

var LINE_BREAK := "----------------------------------"
var num_days := 0
var num_wins := 0
var num_gold_total := 0

	#set(input):		# handles setting a new game_state
		#print("debug set(game_state): attempting to change game_state index from <", str(game_state), "> to <", str(input), ">")
		#var key_found : String = GameState.find_key(input)
		#if key_found:
			#print("debug set(game_state): valid key found")
			#game_state_changed_from.emit(GameState.find_key(game_state))
			#game_state = GameState[key_found]
			#game_state_changed_to.emit(key_found)
			#print("debug set(game_state): game_state set to <" + str(key_found) + "> which is GameState index <" + str(GameState[key_found]) + ">")
			#
		#else:
			#print("debug set(game_state): invalid key")
			#print("debug set(game_state): attempted to set invalid game_state <" + str(input) + ">")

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

	
