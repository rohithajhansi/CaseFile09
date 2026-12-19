extends Node

#signals allow other parts of the game to know 
# when dialoge changes, finsihes, or starts 
signal dialogue_started
signal dialogue_updated(speaker: String, text: String)
signal dialogue_finished


# stores all dialogue items in the current line
var dialogue_lines: Array[Dictionary] = []

#Tracks which dialogue line the player is currently reading 
var current_line_index: int = 0

#checks weather a conversation is currently happening
var is_dialogue_active: bool = false 


#starts a new conversation
func start_dialogue(new_dialogue: Array[Dictionary]) -> void:
    
    #dont start an empty convo
    if new_dialogue.is_empty():
        print("ERROR: No dialogue was provided.")
        return

    #check that every dialogue line has a speaker and text
    for line in new_dialogue:
        if not line.has("speaker") or not line.has("text"):
            print("ERROR: Dialogue line is missing a speaker or text.")
            return

    #store the new conversation 
    dialogue_lines = new_dialogue

    #start at the first time
    current_line_index = 0

    #mark dialogue as active 
    is_dialogue_active = true


    print("Dialogue started!")

    #tell the rest of the game that dialogue has started
    dialogue_started.emit()

    #display the first line
    show_current_line()

#displays the current dialogue line
func show_current_line() -> void: 

    if not is_dialogue_active:
        return

    if current_line_index >= dialogue_lines.size():
        end_dialogue()
        return

    var current_line: Dictionary = dialogue_lines[current_line_index]

    var speaker: String = current_line["speaker"]
    var text: String = current_line["text"]

    print(speaker + ":" + text)

    #send the dialogue information to the UI 
    dialogue_updated.emit(speaker, text)

#moves to the next dialogue line 
func advance_dialogue() -> void:

    if not is_dialogue_active:
        return 

    current_line_index += 1

    #check wheather the conversation has ended
    if current_line_index >= dialogue_lines.size():
        end_dialogue()
        return

    #display the next line
    show_current_line()


#ends the current conversation
func end_dialogue() -> void:

    is_dialogue_active = false

    dialogue_lines.clear()

    current_line_index = 0 

    print("Dialogue finished!")

    #notify the rest of the game
    dialogue_finished.emit()


#returns wheather dialogue is currently active
func get_dialogue_status() -> bool:

    return is_dialogue_active    