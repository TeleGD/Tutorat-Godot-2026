class_name PlayerState
extends State

@onready var mario: Mario = (func get_player() -> Mario:
	var p = owner as Mario
	assert(p != null, "The PlayerState state type must be used only in the mario scene. It needs the owner to be a Mario node.")
	return p
).call()
