
extends Node

signal interact_pressed()
signal inventory_pressed()
signal pause_pressed()


func _input(event: InputEvent) -> void:
    if event.is_action_pressed("interact"):
        interact_pressed.emit()

    elif event.is_action_pressed("inventory"):
        inventory_pressed.emit()

    elif event.is_action_pressed("pause"):
        pause_pressed.emit()


func is_movement_pressed() -> bool:
    return (
        Input.is_action_pressed("move_up")
        or Input.is_action_pressed("move_down")
        or Input.is_action_pressed("move_left")
        or Input.is_action_pressed("move_right")
    )


func get_movement_direction() -> Vector2:
    var direction = Input.get_vector(
        "move_left",
        "move_right",
        "move_up",
        "move_down"
    )

    return direction


func _ready() -> void:
    var interaction_manager = get_node_or_null("/root/InteractionManager")

    if interaction_manager == null:
        push_warning("Input Manager: Interaction Manager was not found.")
        return

    if not interact_pressed.is_connected(_on_interact_pressed):
        interact_pressed.connect(_on_interact_pressed)

    print("Input Manager connected to Interaction Manager.")


func _on_interact_pressed() -> void:
    var interaction_manager = get_node_or_null("/root/InteractionManager")

    if interaction_manager == null:
        push_warning("Interaction Manager is unavailable.")
        return

    interaction_manager.interact()
