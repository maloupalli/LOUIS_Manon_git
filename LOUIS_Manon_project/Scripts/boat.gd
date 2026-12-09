extends Area2D

var direction : Vector2 = Vector2.LEFT
var speed : int = 100

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if position.x < 0:
		direction = Vector2.RIGHT
		$BoatSprite.flip_h = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += direction * speed * delta
