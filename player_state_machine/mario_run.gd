class_name MarioRun
extends PlayerState


func enter(_previous_state_path: String, _data := {}) -> void:
	mario.anim.play("run")

func physics_update(delta: float) -> void:
	var direction := Input.get_axis("ui_left", "ui_right")
	mario.move(direction, delta)
	
	if mario.velocity.x == 0:
		finished.emit("MarioIdle")

	if (mario.can_jump() and Input.is_action_just_pressed("jump")):
		finished.emit("MarioJump")
	elif not mario.is_on_floor() :
		mario.coyotee_buffer = mario.COYOTEE_TIME
		finished.emit("MarioFall")
