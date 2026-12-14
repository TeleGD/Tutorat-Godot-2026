class_name Goomba
extends CharacterBody2D


const SPEED = 50.0

var direction = -1.0
@export var anim_player : AnimationPlayer

var is_dead : bool = false

func _ready() :
	%Hurtbox.body_entered.connect(on_body_entered)
	
func _physics_process(delta: float) -> void:
	
	if is_dead :
		return
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	
	if is_on_wall():
		direction *= -1
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

func on_body_entered(body : Node2D) :
	var dif = self.global_position.y - body.global_position.y
	if dif >= 0 :
		kill()
	if dif < 0 :
		print("mario meurt")
		pass
	pass

func kill():
	anim_player.play("death")
	is_dead = true
	
	
	
	
	
	
	
	
