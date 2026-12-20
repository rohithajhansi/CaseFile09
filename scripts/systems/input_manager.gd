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

func get_movement_pressed() -> bool:
    return(
        Input.is_action_pressed("move_up") or
        Input.is_action_pressed("move_down") or
        Input.is_action_pressed("move_left") or
        Input.is_action_pressed("move_right")
    )

func get_movement_direction() -> Vector2:
    var direction = input.get_vector(
        "move_left",
        "move_right",
        "move_up",
        "move_down"
    )
    return direction 