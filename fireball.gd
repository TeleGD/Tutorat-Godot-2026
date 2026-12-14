extends Area2D

@export var speed : float
@export var fall_speed : float

func _ready() -> void:
	body_entered.connect(on_body_entered)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	self.position.x += speed * delta
	self.position.y += fall_speed * delta


func on_body_entered(body : Node2D):
	if (body is Goomba) :
		var goomba : Goomba = body
		goomba.kill()
