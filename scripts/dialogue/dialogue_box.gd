extends Control

@onready var character_name: Label = $PanelContainer/main_layout/dialogue_content/character_name
@onready var dialogue_text: RichTextLabel = $PanelContainer/main_laypout/dialogue_content/dialogue_text
@onready var next_button: Button = $PanelContainter/main_layout/dialogue_content/next_button


func _ready() -> void:
    hide()


    next_button.pressed.connect(_on_next_button_pressed)


func display_dialogue(speaker: String, text: String) -> void:
    character_name.text = speaker
    dialogue_text.text = text


    show()


func _on_next_button_pressed() -> void:
    print("Next dialogue button pressed!")