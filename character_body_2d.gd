extends CharacterBody2D


const SPEED = 200.0
@export var acc : float
const gravity = 100
@export var fireball : PackedScene
@export var sprite : Sprite2D

@export var JUMP_TIME_TO_PEAK : float
@export var JUMP_TIME_TO_DESCENT : float
@export var JUMP_HEIGHT : float

var jump_velocity : float
var jump_gravity : float
var jump_fall_gravity : float
 
var is_jumping : bool

var COYOTEE_TIME : float = 0.1
var coyotee_buffer : float
var was_on_ground : bool

@export var anim : AnimationPlayer 
func _ready() -> void:
	jump_velocity = -(2.0 * JUMP_HEIGHT) / JUMP_TIME_TO_PEAK
	jump_gravity = -(-2.0 * JUMP_HEIGHT) / (JUMP_TIME_TO_PEAK * JUMP_TIME_TO_PEAK)
	jump_fall_gravity = -(-2.0 * JUMP_HEIGHT) / (JUMP_TIME_TO_DESCENT * JUMP_TIME_TO_DESCENT)

func _process(delta: float) -> void:
	coyotee_buffer -= delta
	
	if (Input.is_action_just_pressed("shoot")) :
		var node = fireball.instantiate()
		add_sibling(node)
		node.position = self.position

func can_jump() :
	return is_on_floor() or coyotee_buffer > 0

func _physics_process(delta: float) -> void:
	if is_on_floor() :
		was_on_ground = true
	
	if was_on_ground and not is_on_floor() :
		coyotee_buffer = COYOTEE_TIME
		was_on_ground = false
	
	# Add the gravity.
	if is_jumping :
		velocity.y += jump_gravity * delta
	else :
		velocity.y += jump_fall_gravity * delta
	
	# Handle jump.
	if Input.is_action_just_pressed("jump") and can_jump():
		velocity.y = jump_velocity
		is_jumping = true
		anim.play("jump")
		
	if is_jumping and Input.is_action_just_released("jump") :
		is_jumping = false
		velocity.y /= 2
		
	if velocity.y > 0 :
		is_jumping = false
		
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x += direction * acc * delta
		velocity.x = clamp(velocity.x, -SPEED, SPEED)
		sprite.flip_h = direction < 0
		if is_on_floor() and not is_jumping :
			anim.play("run")
	else:
		velocity.x = move_toward(velocity.x, 0, acc * delta)
		if is_on_floor() and not is_jumping :
			anim.play("idle")
	move_and_slide()
	
	
	
	


	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
