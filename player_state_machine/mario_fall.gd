class_name MarioFall
extends PlayerState

func enter(_previous_state_path: String, _data := {}) -> void:
	pass

func physics_update(delta: float) -> void:
	var direction := Input.get_axis("ui_left", "ui_right")
	mario.move(direction, delta)
	
	mario.velocity.y += mario.jump_fall_gravity * delta
	if mario.can_jump() and Input.is_action_just_pressed("jump") :
		finished.emit("MarioJump")
	elif mario.is_on_floor() :
		if direction :
			finished.emit("MarioRun")
		else :
			finished.emit("MarioIdle")
