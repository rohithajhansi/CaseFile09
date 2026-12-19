extends Node

var game_started: bool = false
var current_location: String = "detective _office"
var player_name: String = "Investigator"
var collected_evidence: Array[String] = []
var total_evidence_found: int = 0
var story_flags: Dictionary = {}

signal game_started_signal()
signal location_changed(new_location: String)
signal evidence_collected(evidence_id: String)
signal story_flag_changed(flag_name: String)

func start_new_game():
    game_started = true
    current_location = "detective_office"
    collected_evidence.clear()
    total_evidence_found = 0
    story_flags.clear()
    print("CASEFILE 09: New investigation started. Good luck, Investigator!")
    game_started_signal.emit()

func change_location(new_location: String):
    current_location = new_location
    print("You have moved to: %s" % new_location)