extends Node

var current_interactable: Node = null

signal interaction_started(target: Node)
signal interaction_ended(target: Node)

func set_current_interaction(target: Node) -> void:
    if target == null:
        clear_current_interaction()
        return
    if not target.has_method("interact"):
        push_warning("Interaction Manager: Target node does not have an 'interact' method.")
        return
    current_interactable = target

func interact() -> void:
    if current_interactable == null:
        return
    if not is_instance_valid(current_interactable):
        current_interactable = null
        return
    if not current_interactable.has_method("interact"):
        push_warning("Interaction Manager: Current interactable node no longer has an 'interact' method.")
        return
    interaction_started.emit(current_interactable)
    current_interactable.call("interact")

func clear_current_interaction() -> void:
    if current_interactable == null:
        return
    var previous_interactable = current_interactable
    current_interactable = null
    interaction_ended.emit(previous_interactable)

func get_current_interactable() -> Node:
    return current_interactable
