class_name MarioJump
extends PlayerState


func enter(_previous_state_path: String, _data := {}) -> void:
	mario.anim.play("jump")
	mario.velocity.y = mario.jump_velocity

func physics_update(delta: float) -> void:
	var direction := Input.get_axis("ui_left", "ui_right")
	mario.move(direction, delta)

	if (Input.is_action_just_released("jump")):
		mario.velocity.y /= 2
		finished.emit("MarioFall")
	elif (mario.velocity.y > 0):
		finished.emit("MarioFall")
		
	mario.velocity.y += mario.jump_gravity * delta
