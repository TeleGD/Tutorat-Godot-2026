class_name Mario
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
var coyotee_buffer : float = 0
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

func move(direction, delta):
	velocity.x = move_toward(velocity.x, direction * SPEED, acc * delta)
	if direction : 
		sprite.flip_h = direction < 0
	
func _physics_process(_delta: float) -> void:
	move_and_slide()
