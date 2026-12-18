class_name MarioIdle
extends PlayerState

func enter(_previous_state_path: String, _data := {}) -> void:
	mario.anim.play("idle")
	pass

func physics_update(delta: float) -> void:
	var direction := Input.get_axis("ui_left", "ui_right")
	mario.move(direction, delta)

	mario.velocity.y += mario.jump_fall_gravity * delta

	if direction:
		finished.emit("MarioRun")

	if (mario.can_jump() and Input.is_action_just_pressed("jump")):
		finished.emit("MarioJump")
	elif not mario.is_on_floor() :
		mario.coyotee_buffer = mario.COYOTEE_TIME
		finished.emit("MarioFall")
