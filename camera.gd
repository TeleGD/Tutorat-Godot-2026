extends Camera2D

@export var player : Node2D
var speed : float = 10
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	self.position.x = lerpf(self.position.x, player.position.x, delta * speed)
	self.position.y = lerpf(self.position.y, player.position.y, delta * speed)
	
	pass
