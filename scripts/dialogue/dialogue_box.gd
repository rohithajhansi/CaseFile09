extends Control

@onready var character_name: Label = $PanelContainer/main_layout/dialogue_content/character_name
@onready var dialogue_text: RichTextLabel = $PanelContainer/main_layout/dialogue_content/dialogue_text
@onready var next_button: Button = $PanelContainer/main_layout/dialogue_content/next_button
@onready var character_portrait: TextureRect = $PanelContainer/main_layout/character_portrait


func _ready() -> void:
	hide()

	next_button.pressed.connect(_on_next_button_pressed)


func display_dialogue(speaker: String, text: String, portrait: Texture2D = null) -> void: 

	#update the character's name
	character_name.text = speaker

	#update the daialogue text
	dialogue_text.text = text

	#update the character's portrait
	character_portrait.visible = portrait != null

	#display the dialouge box
	show()


func _on_next_button_pressed() -> void:
	print("Next dialogue button pressed!")